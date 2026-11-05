# Review packet: dryad_10_5061_dryad_gxd2547xn

- cid: dryad:10.5061/dryad.gxd2547xn | family: table | census format: generic:csv | device: Shimadzu | licence: CC0-1.0 | census hours 11.98 | census participants unknown
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/dryad_10_5061_dryad_gxd2547xn/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/a592a70c51/scripts/fnirs_bids (commit a592a70c51)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/a592a70c51/scripts/fnirs_bids/configs/dryad_10_5061_dryad_gxd2547xn.json

## Gate report
```json
{
 "id": "dryad_10_5061_dryad_gxd2547xn",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 8257,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 7833,
   "warning:JSON_KEY_RECOMMENDED": 424
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 373,
  "ok": 373,
  "data_exact": 373,
  "n_times_ok": 373,
  "time_equal": 373,
  "mne_ok": 373
 },
 "events": {
  "expected": 2599,
  "tsv": 2599,
  "src_stim_rows": 2599,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0,
  "onsets_beyond_recording": 0,
  "onset_unparsable": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 1596,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 1596,
 "bytes": 1594594142,
 "subjects": 47,
 "hours": 11.937,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'table': 373, 'duplicates_by_fingerprint': 0}; selected 373; ok 373; fail 0; subjects 47 (census measured unknown); hours 11.937; subject rules {'regex': 373}
- errors: 0
- first and last recordings (of 373):
  - {"bids": "sub-FEP01/nirs/sub-FEP01_task-DirectNegative_run-1_nirs.snirf", "n_times_src": 936, "n_times_out": 936, "n_ch_src": 402, "data_exact": true, "time_equal": true, "events_src": 7, "events_tsv": 7, "events_from": "reader_stim", "fs": 8.13008, "duration_s": 115.123, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "HbT channels are stored in a second SNIRF data block (/nirs/data2, same time vector); /nirs/data1 holds the other channels, because mne.io.read_raw_snirf reads only data1 and refuses HbT (dataset config hbt_separate_block: HbT is not HbO+HbR in this release (review l9: max |HbT-(HbO+HbR)| = 4.66 vs max |HbO| = 12.87 in sub-FEP01 DirectNegative run-1), so it is kept, in /nirs/data2)", "hemoglobin values are in mM.cm (concentration x path length) as released (from the documented export con
  - {"bids": "sub-FEP01/nirs/sub-FEP01_task-DirectNegative_run-2_nirs.snirf", "n_times_src": 936, "n_times_out": 936, "n_ch_src": 402, "data_exact": true, "time_equal": true, "events_src": 7, "events_tsv": 7, "events_from": "reader_stim", "fs": 8.13008, "duration_s": 115.123, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "HbT channels are stored in a second SNIRF data block (/nirs/data2, same time vector); /nirs/data1 holds the other channels, because mne.io.read_raw_snirf reads only data1 and refuses HbT (dataset config hbt_separate_block: HbT is not HbO+HbR in this release (review l9: max |HbT-(HbO+HbR)| = 4.66 vs max |HbO| = 12.87 in sub-FEP01 DirectNegative run-1), so it is kept, in /nirs/data2)", "hemoglobin values are in mM.cm (concentration x path length) as released (from the documented export con
  - {"bids": "sub-FEP01/nirs/sub-FEP01_task-DirectPositive_run-1_nirs.snirf", "n_times_src": 936, "n_times_out": 936, "n_ch_src": 402, "data_exact": true, "time_equal": true, "events_src": 7, "events_tsv": 7, "events_from": "reader_stim", "fs": 8.13008, "duration_s": 115.123, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "HbT channels are stored in a second SNIRF data block (/nirs/data2, same time vector); /nirs/data1 holds the other channels, because mne.io.read_raw_snirf reads only data1 and refuses HbT (dataset config hbt_separate_block: HbT is not HbO+HbR in this release (review l9: max |HbT-(HbO+HbR)| = 4.66 vs max |HbO| = 12.87 in sub-FEP01 DirectNegative run-1), so it is kept, in /nirs/data2)", "hemoglobin values are in mM.cm (concentration x path length) as released (from the documented export con
  - {"bids": "sub-TD31/nirs/sub-TD31_task-DivertNegative_run-2_nirs.snirf", "n_times_src": 936, "n_times_out": 936, "n_ch_src": 402, "data_exact": true, "time_equal": true, "events_src": 6, "events_tsv": 6, "events_from": "reader_stim", "fs": 8.13008, "duration_s": 115.123, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "HbT channels are stored in a second SNIRF data block (/nirs/data2, same time vector); /nirs/data1 holds the other channels, because mne.io.read_raw_snirf reads only data1 and refuses HbT (dataset config hbt_separate_block: HbT is not HbO+HbR in this release (review l9: max |HbT-(HbO+HbR)| = 4.66 vs max |HbO| = 12.87 in sub-FEP01 DirectNegative run-1), so it is kept, in /nirs/data2)", "hemoglobin values are in mM.cm (concentration x path length) as released (from the documented export conve
  - {"bids": "sub-TD31/nirs/sub-TD31_task-DivertPositive_run-1_nirs.snirf", "n_times_src": 935, "n_times_out": 935, "n_ch_src": 402, "data_exact": true, "time_equal": true, "events_src": 7, "events_tsv": 7, "events_from": "reader_stim", "fs": 8.13008, "duration_s": 115.003, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "HbT channels are stored in a second SNIRF data block (/nirs/data2, same time vector); /nirs/data1 holds the other channels, because mne.io.read_raw_snirf reads only data1 and refuses HbT (dataset config hbt_separate_block: HbT is not HbO+HbR in this release (review l9: max |HbT-(HbO+HbR)| = 4.66 vs max |HbO| = 12.87 in sub-FEP01 DirectNegative run-1), so it is kept, in /nirs/data2)", "hemoglobin values are in mM.cm (concentration x path length) as released (from the documented export conve
- aggregates over recordings: {'data_exact': 373, 'time_equal': 373, 'mne_ok': 373, 'optodes_differ_from_first_run': 0, 'pos_dim_0': 373, 'events_from_reader_stim': 373}

## Tree (top level + first subject; tree total 1596 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-FEP01
- sub-FEP02
- sub-FEP04
- sub-FEP05
- sub-FEP07
- sub-FEP08
- sub-FEP09
- sub-FEP11
- sub-FEP12
- sub-FEP13
- sub-FEP14
- sub-FEP15
- sub-FEP16
- sub-FEP17
- sub-FEP18
- sub-FEP19
- sub-FEP20
- sub-FEP21
- sub-TD01
- sub-TD02

## dataset_description.json
```
{
  "Name": "fNIRS during live face processing in first-episode psychosis (Singh et al. 2025)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC0-1.0",
  "Authors": [
    "Hirsch, Joy",
    "Sing, Rahul",
    "Zhang, Yanlei",
    "Bhaskar, Dhananjay",
    "Srihari, Vinod",
    "Tek, Cenk",
    "Zhang, Xian",
    "Noah, J. Adam",
    "Krishnaswamy, Smita"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.5061/dryad.gxd2547xn",
    "https://datadryad.org/dataset/doi:10.5061/dryad.gxd2547xn",
    "https://doi.org/10.3389/fpsyt.2025.1518762"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "a592a70c51",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.5061/dryad.gxd2547xn",
      "URL": "https://datadryad.org/dataset/doi:10.5061/dryad.gxd2547xn"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.3389/fpsyt.2025.1518762)."
}

```
## participants.tsv
```
participant_id
sub-FEP01
sub-FEP02
sub-FEP04
sub-FEP05
sub-FEP07
sub-FEP08
sub-FEP09
sub-FEP11
sub-FEP12
sub-FEP13
sub-FEP14
sub-FEP15
sub-FEP16
sub-FEP17
sub-FEP18
sub-FEP19
sub-FEP20
sub-FEP21
sub-TD01
sub-TD02
sub-TD03
sub-TD04
sub-TD05
sub-TD06
sub-TD08
sub-TD09
sub-TD10
sub-TD11
sub-TD12
sub-TD13
sub-TD14
sub-TD15
sub-TD17
sub-TD18
sub-TD19
sub-TD20
sub-TD21
sub-TD22
sub-TD23
sub-TD24
sub-TD25
sub-TD26
sub-TD27
sub-TD28
sub-TD29
sub-TD30
sub-TD31

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Deep multimodal representations and classification of first-episode psychosis via live face processing (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Schizophrenia is a severe psychiatric disorder associated with a wide range of cognitive and neurophysiological dysfunctions and long-term social difficulties. Early detection is expected to reduce the burden of disease by initiating early treatment. In this paper, we test the hypothesis that the [...]

## Source

- Repository: dryad (dryad:10.5061/dryad.gxd2547xn)
- Dataset DOI: https://doi.org/10.5061/dryad.gxd2547xn
- URL: https://datadryad.org/dataset/doi:10.5061/dryad.gxd2547xn
- Creators (repository metadata): Hirsch, Joy; Sing, Rahul; Zhang, Yanlei; Bhaskar, Dhananjay; Srihari, Vinod; Tek, Cenk; Zhang, Xian; Noah, J. Adam; Krishnaswamy, Smita
- Publication year: 2025
- Licence stated by the source: CC0-1.0 (https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- Associated paper: doi:10.3389/fpsyt.2025.1518762 (Deep multimodal representations and classification of first-episode psychosis via live face processing) [paper link (confirmed, repo;reverse;title)]

## Contents of this copy

- Recordings converted: 373 of 373 selected (table files in the release); subjects: 47; total duration: 11.937 h.
- fNIRS recording files found by the census, by format: {'table': 373}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'csv': 592, 'csv#': 1}. They stay available from the source repository.
- Tasks (BIDS task labels): DirectNegative, DirectPositive, DivertNegative, DivertPositive.
- Device (census): Shimadzu.
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWHBO': 49982, 'NIRSCWHBR': 49982, 'MISC': 49982}. channels.tsv units are n/a unless the SNIRF file states a dataUnit or the Data provenance section below gives the unit.

## Participants

- participants.tsv lists the 47 converted subjects. Only participant_id is given as a column; see the notes below for what the release states about the participants.
- Release README: 'SUBJECTCLASS indicates the type of subject, which can be either a TD (typically developed) individual or a FEP (First Episode Psychosis) patient.' Subject labels keep the TD/FEP class and number (TD01-TD31, FEP01-FEP21 in the release).
- Release README: 'For TD, it ranges from 01 to 31, and for FEP patients it ranges from 01 to 21. Note that the missing numbers indicate that there were excessive motion artifacts and we had to discard the corresponding recordings.' These are subject numbers, not ages.
- Paper (doi:10.3389/fpsyt.2025.1518762), scope as stated there and possibly a subset of this release: 'Our study involved 14 FEP patients (2 females, 12 males; mean age: 24.2±4.1 years) and 19 typical controls'. No per-subject demographics are in the release.
- Census value, population: possibly clinical (text mentions clinical/disorder/patient) (source: metadata text).

## Conversion

- signal tables were written to SNIRF 1.1. Hemoglobin columns became processed channels (SNIRF dataType 99999 with dataTypeLabel HbO/HbR/HbT; BIDS types NIRSCWHBO/NIRSCWHBR, HbT as MISC); values are unchanged. The tables carry no probe pair list, so source/detector indices are the channel numbers of the export (S<k>_D<k>), not optode identities; no positions are stored (optodes n/a). Event codes from the marker (or Task) column became stim groups.
- Headerless Shimadzu-derived CSV per run: column 1 time (s), column 2 trigger, column 3 empty, then 134 channels x (oxy, deoxy, total) haemoglobin concentration (README 'DATA-SPECIFIC INFORMATION').
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 373 of 373 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: HbT channels are stored in a second SNIRF data block (/nirs/data2, same time vector); /nirs/data1 holds the other channels, because mne.io.read_raw_snirf reads only data1 and refuses HbT (dataset config hbt_separate_block: HbT is not HbO+HbR in this release (review l9: max |HbT-(HbO+HbR)| = 4.66 vs max |HbO| = 12.87 in sub-FEP01 DirectNegative run-1), so it is kept, in /nirs/data2); hemoglobin values are in mM.cm (concentration x path length) as released (from the documented export convention of the software, not the dataset (https://www.shimadzu.com/an/sites/shimadzu.com.an/files/pim/pim_document_file/brochures/22410/c297-e089.pdf (Shimadzu brochure C297-E089C, copy R6/facts/fu1/sou)); SNIRF dataUnit left out because SNIRF/MNE have no such unit; channels.tsv units states it; probe wavelengths [780.0, 805.0, 830.0] nm (hemoglobin-only source file) from stated by the associated paper (https://doi.org/10.3389/fpsyt.2025.1518762 (Singh et al. 2025 Front Psychiatry, PMC11934110; preprint PMC11581048)); signal table without a probe layout: source/detector indices are the table channel numbers.

## Data provenance

Acquisition facts that the recording files do not state, with where each value comes from. Confidence: stated (the release), paper (associated paper), device-spec (manufacturer specification of the named model), software-convention (documented export convention of the software that wrote the files), derived-from-data (a test on the data).

| Fact | Value | Source | Quote | Confidence |
|---|---|---|---|---|
| Device | Shimadzu LABNIRS | https://doi.org/10.3389/fpsyt.2025.1518762 (Singh et al. 2025 Front Psychiatry, PMC11934110; preprint PMC11581048) | A Shimadzu LABNIRS system (Shimadzu Corp., Kyoto, Japan) was used to collect fNIRS data at a sampling rate of 123 ms (8.13 Hz). | paper |
| Hemoglobin unit | mM*cm | https://www.shimadzu.com/an/sites/shimadzu.com.an/files/pim/pim_document_file/brochures/22410/c297-e089.pdf (Shimadzu brochure C297-E089C, copy R6/facts/fu1/... | Brochure p.4 "the change in Hb (change in Hb concentration multiplied by the path length) is determined instead"; p.13 axis "Hb concentration fluctuations (mM cm)"; Noah 2015: "total-Hb) concentration changes as ΔoxyHb, ΔdeoxyHb, and ΔtotalHb respectively in an arbitrary unit (μM cm) using the following equations: ΔoxyHb = -1.4887 × Δabs 780 + 0.5970 
```
## sample sub-FEP01/nirs/sub-FEP01_task-DirectNegative_run-1_nirs.json
```
{
  "TaskName": "DirectNegative",
  "SamplingFrequency": 8.13008,
  "NIRSChannelCount": 268,
  "NIRSSourceOptodeCount": 134,
  "NIRSDetectorOptodeCount": 134,
  "RecordingDuration": 115.123,
  "RecordingType": "continuous",
  "MiscChannelCount": 134,
  "SamplingFrequencyNote": "SamplingFrequency is 1 / median sample interval: the time vector is not exactly regular; the exact sample times are in the SNIRF time array",
  "FactsProvenance": {
    "device": {
      "Value": "Shimadzu LABNIRS",
      "Confidence": "paper",
      "Source": "https://doi.org/10.3389/fpsyt.2025.1518762 (Singh et al. 2025 Front Psychiatry, PMC11934110; preprint PMC11581048)",
      "Quote": "A Shimadzu LABNIRS system (Shimadzu Corp., Kyoto, Japan) was used to collect fNIRS data at a sampling rate of 123 ms (8.13 Hz)."
    },
    "hb_unit": {
      "Value": "mM*cm",
      "Confidence": "software-convention",
      "Source": "https://www.shimadzu.com/an/sites/shimadzu.com.an/files/pim/pim_document_file/brochures/22410/c297-e089.pdf (Shimadzu brochure C297-E089C, copy R6/facts/fu1/sources/c297-e089.pdf); Noah et al. 2015 JoVE 100:e52116, doi:10.3791/52116, PMC4544944 (LABNIRS; Hirsch lab + Shimadzu co-authors)",
      "Quote": "Brochure p.4 \"the change in Hb (change in Hb concentration multiplied by the path length) is determined instead\"; p.13 axis \"Hb concentration fluctuations (mM cm)\"; Noah 2015: \"total-Hb) concentration changes as ΔoxyHb, ΔdeoxyHb, and ΔtotalHb respectively in an arbitrary unit 
```
## sample sub-FEP01/nirs/sub-FEP01_task-DirectNegative_run-1_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 hbo	NIRSCWHBO	S1	D1	n/a	mM.cm	good
S1_D1 hbr	NIRSCWHBR	S1	D1	n/a	mM.cm	good
S2_D2 hbo	NIRSCWHBO	S2	D2	n/a	mM.cm	good
S2_D2 hbr	NIRSCWHBR	S2	D2	n/a	mM.cm	good
S3_D3 hbo	NIRSCWHBO	S3	D3	n/a	mM.cm	good
S3_D3 hbr	NIRSCWHBR	S3	D3	n/a	mM.cm	good
S4_D4 hbo	NIRSCWHBO	S4	D4	n/a	mM.cm	good
S4_D4 hbr	NIRSCWHBR	S4	D4	n/a	mM.cm	good
S5_D5 hbo	NIRSCWHBO	S5	D5	n/a	mM.cm	good
S5_D5 hbr	NIRSCWHBR	S5	D5	n/a	mM.cm	good
S6_D6 hbo	NIRSCWHBO	S6	D6	n/a	mM.cm	good
S6_D6 hbr	NIRSCWHBR	S6	D6	n/a	mM.cm	good
S7_D7 hbo	NIRSCWHBO	S7	D7	n/a	mM.cm	good
S7_D7 hbr	NIRSCWHBR	S7	D7	n/a	mM.cm	good
S8_D8 hbo	NIRSCWHBO	S8	D8	n/a	mM.cm	good
S8_D8 hbr	NIRSCWHBR	S8	D8	n/a	mM.cm	good
S9_D9 hbo	NIRSCWHBO	S9	D9	n/a	mM.cm	good
S9_D9 hbr	NIRSCWHBR	S9	D9	n/a	mM.cm	good
S10_D10 hbo	NIRSCWHBO	S10	D10	n/a	mM.cm	good
S10_D10 hbr	NIRSCWHBR	S10	D10	n/a	mM.cm	good
S11_D11 hbo	NIRSCWHBO	S11	D11	n/a	mM.cm	good
S11_D11 hbr	NIRSCWHBR	S11	D11	n/a	mM.cm	good
S12_D12 hbo	NIRSCWHBO	S12	D12	n/a	mM.cm	good
S12_D12 hbr	NIRSCWHBR	S12	D12	n/a	mM.cm	good
S13_D13 hbo	NIRSCWHBO	S13	D13	n/a	mM.cm	good
S13_D13 hbr	NIRSCWHBR	S13	D13	n/a	mM.cm	good
S14_D14 hbo	NIRSCWHBO	S14	D14	n/a	mM.cm	good
S14_D14 hbr	NIRSCWHBR	S14	D14	n/a	mM.cm	good
S15_D15 hbo	NIRSCWHBO	S15	D15	n/a	mM.cm	good
S15_D15 hbr	NIRSCWHBR	S15	D15	n/a	mM.cm	good
S16_D16 hbo	NIRSCWHBO	S16	D16	n/a	mM.cm	good
S16_D16 hbr	NIRSCWHBR	S16	D16	n/a	mM.cm	good
S17_D17 hbo	NIRSCWHBO	S17	D17	n/a	mM.cm	good
S17_D17 hbr	NIRSCWHBR	S17	D17
```
## sample sub-FEP01/nirs/sub-FEP01_task-DirectNegative_run-1_events.tsv
```
onset	duration	trial_type	value
0.0	n/a	2	1.0
9.963	n/a	1088	1.0
19.065	n/a	1088	1.0
40.098	n/a	1088	1.0
49.077	n/a	1088	1.0
69.987	n/a	1088	1.0
79.089	n/a	1088	1.0

```
## sample sub-FEP01/nirs/sub-FEP01_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	n/a	n/a	n/a	n/a	n/a	n/a
S2	source	n/a	n/a	n/a	n/a	n/a	n/a
S3	source	n/a	n/a	n/a	n/a	n/a	n/a
S4	source	n/a	n/a	n/a	n/a	n/a	n/a
S5	source	n/a	n/a	n/a	n/a	n/a	n/a
S6	source	n/a	n/a	n/a	n/a	n/a	n/a
S7	source	n/a	n/a	n/a	n/a	n/a	n/a
S8	source	n/a	n/a	n/a	n/a	n/a	n/a
S9	source	n/a	n/a	n/a	n/a	n/a	n/a
S10	source	n/a	n/a	n/a	n/a	n/a	n/a
S11	source	n/a	n/a	n/a	n/a	n/a	n/a
S12	source	n/a	n/a	n/a	n/a	n/a	n/a
S13	source	n/a	n/a	n/a	n/a	n/a	n/a
S14	source	n/a	n/a	n/a	n/a	n/a	n/a
S15	source	n/a	n/a	n/a	n/a	n/a	n/a
S16	source	n/a	n/a	n/a	n/a	n/a	n/a
S17	source	n/a	n/a	n/a	n/a	n/a	n/a
S18	source	n/a	n/a	n/a	n/a	n/a	n/a
S19	source	n/a	n/a	n/a	n/a	n/a	n/a
S20	source	n/a	n/a	n/a	n/a	n/a	n/a
S21	source	n/a	n/a	n/a	n/a	n/a	n/a
S22	source	n/a	n/a	n/a	n/a	n/a	n/a
S23	source	n/a	n/a	n/a	n/a	n/a	n/a
S24	source	n/a	n/a	n/a	n/a	n/a	n/a
S25	source	n/a	n/a	n/a	n/a	n/a	n/a
S26	source	n/a	n/a	n/a	n/a	n/a	n/a
S27	source	n/a	n/a	n/a	n/a	n/a	n/a
S28	source	n/a	n/a	n/a	n/a	n/a	n/a
S29	source	n/a	n/a	n/a	n/a	n/a	n/a
S30	source	n/a	n/a	n/a	n/a	n/a	n/a
S31	source	n/a	n/a	n/a	n/a	n/a	n/a
S32	source	n/a	n/a	n/a	n/a	n/a	n/a
S33	source	n/a	n/a	n/a	n/a	n/a	n/a
S34	source	n/a	n/a	n/a	n/a	n/a	n/a
S35	source	n/a	n/a	n/a	n/a	n/a	n/a
S36	source	n/a	n/a	n/a	n/a	n/a	n/a
S37	source	n/a	n/a	n/a	n/a	n/a	n/a
S38	source	n/a	n/a	n/a	n/a	n/a	n/a
S39	source	n/a	n/a	n/a	n/a	n/a	n/a
S40	source	n/a	n/a	n/a	n/a	n/a	n/a
S41	source	n/a	n/a	n/a	n/a	n/a	n/a
S42	source	n/a	n/a	n/a	n/
```
## sample sub-FEP01/nirs/sub-FEP01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "The source file stores no optode positions; optodes.tsv coordinates are n/a."
}

```
