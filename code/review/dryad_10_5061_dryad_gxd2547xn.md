VERDICT: FIX

# QA review: dryad_10_5061_dryad_gxd2547xn (lane 9, 5 Nov)

Tree: R6/work/dryad_10_5061_dryad_gxd2547xn/bids (converted 09:55Z, snapshot c23d9f42a1, config configs/dryad_10_5061_dryad_gxd2547xn.json).
Packet R6/reviews/packets/dryad_10_5061_dryad_gxd2547xn.md (10:37Z, newer than gate_report 09:57Z). No previous review file.

## Summary
Hirsch-lab FEP/TD live-face fNIRS release: 373 headerless Shimadzu-derived CSVs (134 ch x oxy/deoxy/total) -> 373 SNIRF, 47 subjects.
The data path itself is right: column order, the per-channel HbO/HbR/HbT mapping, time vector and triggers all check out against the source README.
The MNE load check fails on every file because of **HbT channels in /nirs/data1**, not because of wavelengths. Wavelengths 780/805/830 nm are already
carried from the confirmed paper. This is a converter representation problem (class a), fixable in code only. One README line is invented: a census "age range" that is really the subject-ID range.

## Load-check reason (R6/loadcheck/dryad_10_5061_dryad_gxd2547xn.json)
`read_raw_snirf can only handle processed data in the form of optical density or HbO/HbR, but got type fhbt`, 373/373 files.
mne/io/snirf/_snirf.py:375-383 raises on any processed dataTypeLabel other than HbO/HbR. The tree writes 134 `HbT` measurements
(dataType 99999, label `HbT`) interleaved in data1 (measurementList3, 6, ... checked: ML135 = HbT S45, ML269 = HbR S90, matching column order).
Wavelengths are present: probe/wavelengths = [780, 805, 830] (from paper, note in the conversion report), so this file would load once HbT is out of data1.
HbT is **not** derivable from the other two: max |HbT-(HbO+HbR)| = 4.66 against max |HbO| = 12.87 in sub-FEP01 DirectNegative run-1. So dropping it would lose source data and is not an acceptable fix.

## Findings

### P1-1 HbT in data1 blocks MNE for the whole dataset (class a, NEEDS_CODE)
- Evidence: above. All 373 files fail. The gate reports mne_ok 0/373, but because the gate only checks data identity, this passes as GATE_OK.
- Fix: write HbO/HbR to /nirs/data1 and HbT to a second block /nirs/data2 (SNIRF allows several dataN groups; MNE reads data1 only).
  Extend the round-trip check to compare data1+data2 against the source columns. channels.tsv can stay as is (HbT rows type MISC).

### P1-2 README states an invented age range
- README "## Participants": "Census value, age range: 01-31 years (source: metadata/paper text)". The source README only says
  "SUBJECTID indicates the subject number. For TD, it ranges from 01 to 31, and for FEP patients it ranges from 01 to 21". The census row
  (age_range '01-31 years') took subject numbers for ages. The paper sentence already in the README gives FEP mean age 24.2±4.1.
- Fix (config): add `participants_note`. dataset_text.py:415 then suppresses the census age_range/sex_split lines and the
  3x repeated paper quote (P3-1). See PROPOSED_CONFIG.

### P2-1 All-NaN channels marked `good`
- sub-FEP01 DirectNegative run-1: columns 390-392 (channel 131, HbO/HbR/HbT) are NaN for all 936 samples, but channels.tsv status is `good`.
  I checked only this one file. Fix (code): set status `bad` with status_description "all samples NaN in source" when a column is entirely NaN.

### P2-2 Optode counts are channel-number placeholders
- nirs.json NIRSSourceOptodeCount/NIRSDetectorOptodeCount = 134/134 come from S<k>_D<k> = channel k, not from the probe. The README says this
  (Conversion section), but the sidecar values read as facts. Fix (code): omit both counts when the layout is unknown, or keep them and add a sidecar note.

### P2-3 Event semantics are thin
- Codes over the tree: 1088 x2226, 2 x372, 1090 x1. Each run has six `1088` marks in pairs about 9 s apart (9.96/19.07, 40.10/49.08, ...), plus
  a code-2 mark at t=0 on the first row. The source README defines only "trigger value >0 and <3000 ... onset of the stimulus" and "four
  conditions consisting of a total of 24 events" (= 3 per run). It does not say whether the second mark of each pair is an offset, so this is NOT_STATED: meaning of the paired 1088 marks and of code 2/1090.
  Fix (config): `events_note` quoting the README and stating the observed pairing as an observation (see config). Do not turn the pairs into durations.

### P3-1 Same paper sentence printed three times
- "Paper text on participants / mean age / sex split" repeat one truncated quote. This is gone once participants_note is set.

### P3-2 Unused `task` key
- Config `"task": "facegaze"` is never used because task_regex sets the labels (DirectNegative etc.). Remove it, or keep it as a fallback.

### P3-3 wavelengthIndex 0 in processed measurements
- measurementList*/wavelengthIndex = 0 (SNIRF indices are 1-based). MNE ignores it for Hb, but strict SNIRF checkers may not. Fix (code): omit it or set it to 1.

## NOT_STATED (looked in source README.md, packet, census row, conversion notes)
- Hb concentration unit (README: "concentration" only) -> n/a is correct.
- Meaning of the paired 1088 marks / code 2 / code 1090 (README trigger paragraph).

## NEEDS_CODE
1. HbT (and any non-HbO/HbR processed label) goes to /nirs/data2; round trip covers both blocks (P1-1).
2. channels.tsv status `bad` for all-NaN source columns (P2-1).
3. Omit or annotate NIRSSource/DetectorOptodeCount when S/D = channel number (P2-2).
4. wavelengthIndex for processed Hb measurements (P3-3).

## Checks performed
- Read the config, packet, conversion_report (373 ok, data_exact 373, events 2599 = source), gate (validator 0 errors, privacy 0), and loadcheck.
- h5py on sub-FEP01 DirectNegative run-1: data (936x402), time step 0.12-0.13 s (fs 8.13 Hz = 1/median, as the sidecar note says), measurementList
  order vs config kind_map (correct), probe wavelengths, stim groups, metaDataTags (SubjectID = BIDS label, dates `unknown`).
- Source README.md (Dryad): column layout (0-based time=0, trigger=1, empty=2, data 3..404 = 402 = 134x3) matches the config. Subject
  range TD 01-31 / FEP 01-21 with gaps for discarded recordings matches the 29 TD + 18 FEP = 47 in participants.tsv. Labels keep TD/FEP plain codes.
- Privacy: the tree README/JSON carry none of the source README contact e-mails. Recording dates are `unknown`.
- MNE source line causing the failure (mne 1.13, _snirf.py:375-383).

## Not covered
- NaN scan of the other 372 files. The paper's wavelength sentence was not re-read (it comes from the conversion note; the paper link is labelled confirmed).
- MNI channel positions (fnirs_*_xyz.csv) are left out (listed as a known gap). BIDS-NIRS has no channel-position file, so this is a follow-up only.

## PROPOSED_CONFIG
```json
{
 "reader": "table",
 "include_regex": "data/fnirs_(TD|FEP)_\\d+_(Direct|Divert)_(Positive|Negative)_run\\d\\.csv$",
 "exclude_regex": "_xyz\\.csv$",
 "table": {
  "kind": "csv",
  "sep": ",",
  "skiprows": 0,
  "header": false,
  "time_col": 0,
  "time_scale": 1,
  "columns": [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314, 315, 316, 317, 318, 319, 320, 321, 322, 323, 324, 325, 326, 327, 328, 329, 330, 331, 332, 333, 334, 335, 336, 337, 338, 339, 340, 341, 342, 343, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374, 375, 376, 377, 378, 379, 380, 381, 382, 383, 384, 385, 386, 387, 388, 389, 390, 391, 392, 393, 394, 395, 396, 397, 398, 399, 400, 401, 402, 403, 404],
  "kind_map": {
   "HbO": "^col(3|6|9|12|15|18|21|24|27|30|33|36|39|42|45|48|51|54|57|60|63|66|69|72|75|78|81|84|87|90|93|96|99|102|105|108|111|114|117|120|123|126|129|132|135|138|141|144|147|150|153|156|159|162|165|168|171|174|177|180|183|186|189|192|195|198|201|204|207|210|213|216|219|222|225|228|231|234|237|240|243|246|249|252|255|258|261|264|267|270|273|276|279|282|285|288|291|294|297|300|303|306|309|312|315|318|321|324|327|330|333|336|339|342|345|348|351|354|357|360|363|366|369|372|375|378|381|384|387|390|393|396|399|402)$",
   "HbR": "^col(4|7|10|13|16|19|22|25|28|31|34|37|40|43|46|49|52|55|58|61|64|67|70|73|76|79|82|85|88|91|94|97|100|103|106|109|112|115|118|121|124|127|130|133|136|139|142|145|148|151|154|157|160|163|166|169|172|175|178|181|184|187|190|193|196|199|202|205|208|211|214|217|220|223|226|229|232|235|238|241|244|247|250|253|256|259|262|265|268|271|274|277|280|283|286|289|292|295|298|301|304|307|310|313|316|319|322|325|328|331|334|337|340|343|346|349|352|355|358|361|364|367|370|373|376|379|382|385|388|391|394|397|400|403)$",
   "HbT": "^col(5|8|11|14|17|20|23|26|29|32|35|38|41|44|47|50|53|56|59|62|65|68|71|74|77|80|83|86|89|92|95|98|101|104|107|110|113|116|119|122|125|128|131|134|137|140|143|146|149|152|155|158|161|164|167|170|173|176|179|182|185|188|191|194|197|200|203|206|209|212|215|218|221|224|227|230|233|236|239|242|245|248|251|254|257|260|263|266|269|272|275|278|281|284|287|290|293|296|299|302|305|308|311|314|317|320|323|326|329|332|335|338|341|344|347|350|353|356|359|362|365|368|371|374|377|380|383|386|389|392|395|398|401|404)$"
  },
  "marker_col": 1
 },
 "subject_regex": "fnirs_((?:TD|FEP)_\\d+)_",
 "task_regex": "fnirs_(?:TD|FEP)_\\d+_((?:Direct|Divert)_(?:Positive|Negative))_run",
 "run_regex": "_run(\\d)\\.csv$",
 "table_note": "Headerless Shimadzu-derived CSV per run: column 1 time (s), column 2 trigger, column 3 empty, then 134 channels x (oxy, deoxy, total) haemoglobin concentration (README 'DATA-SPECIFIC INFORMATION').",
 "participants_note": [
  "Release README: 'SUBJECTCLASS indicates the type of subject, which can be either a TD (typically developed) individual or a FEP (First Episode Psychosis) patient.' Subject labels keep the TD/FEP class and number (TD01-TD31, FEP01-FEP21 in the release).",
  "Release README: 'For TD, it ranges from 01 to 31, and for FEP patients it ranges from 01 to 21. Note that the missing numbers indicate that there were excessive motion artifacts and we had to discard the corresponding recordings.' These are subject numbers, not ages.",
  "Paper (doi:10.3389/fpsyt.2025.1518762), scope as stated there and possibly a subset of this release: 'Our study involved 14 FEP patients (2 females, 12 males; mean age: 24.2±4.1 years) and 19 typical controls'. No per-subject demographics are in the release."
 ],
 "events_note": "Events are the non-zero codes of the trigger column (README: 'The main ones relevant to the data set are those with a trigger value >0 and < 3000, which indicates the onset of the stimulus'). Observed codes: 1088 (six per run, in pairs about 9 s apart), 2 (first row, t = 0) and 1090 (one run). The release does not define the individual codes or whether the second mark of a pair ends a block; durations are n/a.",
 "known_gaps": [
  "concentration unit not stated -> n/a",
  "README: only trigger values >0 and <3000 are stimulus onsets; every non-zero trigger code is written as an event with its code as trial_type",
  "first row (time 0) holds a trigger code and mostly zero Hb values, kept as exported",
  "channel positions are in fnirs_<class>_<id>_xyz.csv (MNI), not converted; openface and EEG csv files are excluded",
  "README says Condition 4 is 'Diverted Gaze and Positive Movie' in one list and 'DIVERT + NEGATIVE' in another; task label is taken from the file name (Divert_Negative)",
  "subject label keeps the TD/FEP group (TD_nn, FEP_nn)",
  "some channels are NaN for the whole recording in the source (e.g. channel 131 in sub-FEP01 DirectNegative run-1), kept as exported"
 ]
}
```
