VERIFY: UNRESOLVED
P1-1 UNRESOLVED (pending, not failed) fix present in 78/78 complete SNIRF files: /nirs/data1 = 268 ch (134 HbO + 134 HbR), /nirs/data2 = 134 HbT, same time vector; every value equal to bids.prev-1105111340; mne.io.read_raw_snirf loads sub-FEP01 DirectNegative run-1 (268 ch hbo/hbr, 936 samples). Gate and load check of the full tree have not run yet.
P1-2 UNRESOLVED (pending) config 4eab3d511d has participants_note; dataset_text.py:487 then drops the census age_range line. bids/README is not written yet, so the wording cannot be checked.

# Fix verification: dryad_10_5061_dryad_gxd2547xn (5 Nov, ~11:40Z)

## Why UNRESOLVED
The conversion is still running. It is not a failure.
- R6/work/dryad_10_5061_dryad_gxd2547xn/STATE, last line: `2026-11-05T11:13:40Z fb-l9-r2-4eab3d511d CONVERT start commit=4eab3d511d`. There is no CONVERT_DONE, GATE or gated_ok line yet.
- conv/convert.log: `[11:36:24] 76/373 ok=76`. That is about 25 files every 7 min, so CONVERT_DONE should come at about 13:00Z, with the gate after it.
- conv/ holds only convert.log and stage/. There is no conversion_report, gate_report or bids/README yet, and R6/loadcheck/dryad_10_5061_dryad_gxd2547xn.json is still the one for the old tree.
- Fix: none needed. Let the job finish, then re-run this check. The items still open are listed under "To re-check".

## Evidence collected so far (78 SNIRF files older than 90 s, sub-FEP01..FEP0x, compared with bids.prev-1105111340 = snapshot c23d9f42a1)
Read-only h5py comparison, file by file:
- Every file has blocks `data1` and `data2`. data1 holds 268 measurements, labels {HbO: 134, HbR: 134}. data2 holds 134, all `HbT`. dataType is 99999 throughout.
- data1/time equals data2/time in 78/78 files, and data1/time equals the previous tree's time in 78/78.
- Values: I joined data1+data2 and matched each column to the previous tree by (source index, label). All 402 columns are equal (NaN-aware) in 78/78 files. No data was lost or reordered.
- The data1 order equals the previous non-HbT order in 78/78. The stim groups equal the previous tree's in 78/78.
- Probe wavelengths are still [780, 805, 830]. wavelengthIndex is 0 in data1 and data2 (review P3-3, not in scope).
- MNE 1.13 read_raw_snirf on sub-FEP01_task-DirectNegative_run-1: 268 channels, types {hbo, hbr}, sfreq 8.1318, 936 samples, 7 annotations. The old tree failed here with `got type fhbt`.
- channels.tsv (same file) has 402 rows: 134 NIRSCWHBO, 134 NIRSCWHBR, 134 MISC, as the notes say. Channel 131 hbo/hbr/hbt is `bad` here and was already `bad` in the previous tree, so review P2-1 was not a defect for this file.
- Converter: convert.py:1193 re-reads the output with read_snirf_all_blocks when hbt_separate_block is set, so the round trip covers data2. convert.py:832 sets n_block1.

## To re-check once STATE reads gated_ok
1. conversion_report: 373 ok and data_exact 373. gate_report: validator 0 errors, events 2599, privacy 0.
2. R6/loadcheck/<ID>.json for the new tree: LOAD_OK 373/373. Also confirm mne_bids read_raw_bids accepts 402 channels.tsv rows against 268 raw channels with warnings only.
3. bids/README "## Participants" shows the three participants_note lines, with no "Census value, age range: 01-31 years" line and no repeated paper quote.
4. Repeat the data1/data2-vs-prev comparison on the remaining 295 files. The python -c above takes about 1 s per file.

No new P0 seen in the files checked.
