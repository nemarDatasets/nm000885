[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000885-blue)](https://doi.org/10.82901/nemar.nm000885)

# Deep multimodal representations and classification of first-episode psychosis via live face processing

This is an fNIRS-only copy. It holds no sourcedata/ folder: the original release files, including the EEG and OpenFace data, are at https://doi.org/10.5061/dryad.gxd2547xn.

[![Paper DOI](https://img.shields.io/badge/Paper%20DOI-10.3389%2Ffpsyt.2025.1518762-blue)](https://doi.org/10.3389/fpsyt.2025.1518762)

NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). Please cite the original release.
## Dataset type: derivative
- dataset_description.json says DatasetType "derivative" because the release holds oxygenated haemoglobin (HbO) and deoxygenated haemoglobin (HbR) concentration changes, not measured light intensities. The values are those of the release, unchanged.
- The associated paper (doi:10.3389/fpsyt.2025.1518762) says: "The amount of light absorbed by the blood was converted to concentrations of OxyHb and deOxyHb using the Beer-Lambert equation." Whether further processing steps described in the paper (for example filtering, detrending or motion correction) were applied to the released files is not stated by the source, unless noted elsewhere in this README. Source format as read by the converter: signal tables.
## Overview

This dataset holds fNIRS recordings of patients with first-episode psychosis (FEP) and typically developed (TD) participants during live face-to-face interaction. The study tests whether combining fNIRS, EEG, facial features and clinical information predicts early psychosis better than a single modality. Only the fNIRS part of the release is included here.

Task, as described in the paper (doi:10.3389/fpsyt.2025.1518762): participant and partner sit 140 cm apart with a glass panel between them that switches between clear and opaque. The partner watches a 4 s movie clip, then looks for 5 s at the participant's eyes (direct gaze) or shoulder (diverted gaze). This 9 s sequence is done twice, followed by 12 s of rest with the glass opaque. The resulting 30 s block is repeated three times per run.

| Task label | Partner's gaze | Partner's movie clip |
|---|---|---|
| DirectPositive | direct | positive |
| DirectNegative | direct | negative |
| DivertPositive | diverted | positive |
| DivertNegative | diverted | negative |

Run 1 and run 2 are the first and second run of a condition (RUNID in the release file names).

## Citation and contact

Hirsch, Joy, Sing, Rahul, Zhang, Yanlei, Bhaskar, Dhananjay, Srihari, Vinod, Tek, Cenk, Zhang, Xian, Noah, J. Adam, Krishnaswamy, Smita. "Deep multimodal representations and classification of first-episode psychosis via live face processing". https://datadryad.org/dataset/doi:10.5061/dryad.gxd2547xn. This deposit is a BIDS conversion of the fNIRS files of that release.

## Source

- Repository: dryad (dryad:10.5061/dryad.gxd2547xn)
- Dataset DOI: https://doi.org/10.5061/dryad.gxd2547xn
- URL: https://datadryad.org/dataset/doi:10.5061/dryad.gxd2547xn
- Creators (repository metadata): Hirsch, Joy; Sing, Rahul; Zhang, Yanlei; Bhaskar, Dhananjay; Srihari, Vinod; Tek, Cenk; Zhang, Xian; Noah, J. Adam; Krishnaswamy, Smita
- Publication year: 2025
- Version converted: 2 (the published Dryad version, 17 March 2025; files data.tar.gz and README.md)
- Licence stated by the source: CC0-1.0 (https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- Associated paper: doi:10.3389/fpsyt.2025.1518762 (Deep multimodal representations and classification of first-episode psychosis via live face processing) [paper link (confirmed, repo;reverse;title)]


## Licence and ethics

- Licence: CC0-1.0, as declared by the source repository.
- Ethics, quoted from the paper (doi:10.3389/fpsyt.2025.1518762) and recorded in dataset_description.json:
  - "All participants provided written informed consent in accordance with guidelines approved by the Yale University Human Investigation Committee (HIC # 1501015178)."
  - "The studies involving humans were approved by Yale Human Research Protection Program."
  - "The participants provided their written informed consent to participate in this study in accordance with protocol # HIC-2000028094 (typical subjects) and protocol # HIC-1501015178 (patients)."

## At a glance

- 47 participant(s); 373 SNIRF recording(s); task(s): DirectNegative, DirectPositive, DivertNegative, DivertPositive; device (sidecar): Shimadzu LABNIRS; sampling 8.13008 Hz (see the Conversion section).

## Contents of this copy

- Scope: fNIRS-only NEMAR release. EEG and OpenFace files from the upstream Dryad bundle (data.tar.gz) are omitted from both the BIDS conversion and this repository; they remain available at https://doi.org/10.5061/dryad.gxd2547xn.

- Recordings converted: 373 of 374 non-empty source recordings (TD14 Direct Negative run 1, 2.0 MB, omitted during initial conversion) selected (table files in the release); subjects: 47; total duration: 11.937 h.
- fNIRS recording files found by the census, by format: {'table': 373}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'csv': 592, 'csv#': 1}. They stay available from the source repository.
- Tasks (BIDS task labels): DirectNegative, DirectPositive, DivertNegative, DivertPositive.
- Device (census): Shimadzu.
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWHBO': 49982, 'NIRSCWHBR': 49982, 'MISC': 49982}. channels.tsv units are n/a unless the SNIRF file states a dataUnit or the Data provenance section below gives the unit.

## Participants

- participants.tsv lists the 47 converted subjects. Columns are participant_id and group (FEP or TD, from the subject class in the release file names); see the notes below for what the release states about the participants.
- Release README: 'SUBJECTCLASS indicates the type of subject, which can be either a TD (typically developed) individual or a FEP (First Episode Psychosis) patient.' Subject labels keep the TD/FEP class and number (TD01-TD31, FEP01-FEP21 in the release).
- Release README: 'For TD, it ranges from 01 to 31, and for FEP patients it ranges from 01 to 21. Note that the missing numbers indicate that there were excessive motion artifacts and we had to discard the corresponding recordings.' These are subject numbers, not ages.
- Paper (doi:10.3389/fpsyt.2025.1518762), scope as stated there and possibly a subset of this release: 'Our study involved 14 FEP patients (2 females, 12 males; mean age: 24.2±4.1 years) and 19 typical controls'. No per-subject demographics are in the release.
- Census value, population: possibly clinical (text mentions clinical/disorder/patient) (source: metadata text).

## Conversion

- signal tables were written to SNIRF 1.1. Hemoglobin columns became processed channels (SNIRF dataType 99999 with dataTypeLabel HbO/HbR/HbT; BIDS types NIRSCWHBO/NIRSCWHBR, HbT as MISC); values are unchanged. The tables carry no probe pair list, so source/detector indices are the channel numbers of the export (S<k>_D<k>), not optode identities; no positions are stored (optodes n/a). Event codes from the marker (or Task) column became stim groups.
- Headerless Shimadzu-derived CSV per run: column 1 time (s), column 2 trigger, column 3 empty, then 134 channels x (oxy, deoxy, total) haemoglobin concentration (README 'DATA-SPECIFIC INFORMATION').
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.

## Data provenance

Acquisition facts that the recording files do not state, with where each value comes from. Confidence: stated (the release), paper (associated paper), device-spec (manufacturer specification of the named model), software-convention (documented export convention of the software that wrote the files), derived-from-data (a test on the data).

| Fact | Value | Source | Quote | Confidence |
|---|---|---|---|---|
| Device | Shimadzu LABNIRS | https://doi.org/10.3389/fpsyt.2025.1518762 (Singh et al. 2025 Front Psychiatry, PMC11934110; preprint PMC11581048) | A Shimadzu LABNIRS system (Shimadzu Corp., Kyoto, Japan) was used to collect fNIRS data at a sampling rate of 123 ms (8.13 Hz). | paper |
| Hemoglobin unit | mM*cm | https://www.shimadzu.com/an/sites/shimadzu.com.an/files/pim/pim_document_file/brochures/22410/c297-e089.pdf (Shimadzu brochure C297-E089C) | Brochure p.4 "the change in Hb (change in Hb concentration multiplied by the path length) is determined instead"; p.13 axis "Hb concentration fluctuations (mM cm)"; Noah 2015: "total-Hb) concentration changes as ΔoxyHb, ΔdeoxyHb, and ΔtotalHb respectively in an arbitrary unit (μM cm) using the following equations: ΔoxyHb = -1.4887 × Δabs 780 + 0.5970 × Δabs 805 + 1.4847 × Δabs 830" | software-convention |
| Wavelengths (nm) | 780, 805, 830 | https://doi.org/10.3389/fpsyt.2025.1518762 (Singh et al. 2025 Front Psychiatry, PMC11934110; preprint PMC11581048) | Each emitter transmitted three wavelengths of light, 780, 805, and 830 nm, and each detector measured the amount of light that was not absorbed. | paper |
| Sampling frequency (Hz) | 8.13 | https://doi.org/10.3389/fpsyt.2025.1518762 (Singh et al. 2025 Front Psychiatry, PMC11934110; preprint PMC11581048) | at a sampling rate of 123 ms (8.13 Hz) | paper |
| Channel layout | col1 time (s), col2 trigger (>0 and <3000 = stimulus onset), col3 empty, then... | a release file (.md) | Column 2 is trigger. ... those with a trigger value >0 and < 3000, which indicates the onset of the stimulus. * Column 3 is empty (no information) * Column 4 is the oxyhemoglobin concentration of ch1. | stated |
| Path length | sd_distance_mm=27.5 (head circ. <56.5 cm) or 30 (>56.5 cm); dpf=None | https://doi.org/10.3389/fpsyt.2025.1518762 (Singh et al. 2025 Front Psychiatry, PMC11934110; preprint PMC11581048) | The distance between optodes was 2.75 cm or 3 cm, respectively, for participants with head circumferences less than 56.5 cm or greater than 56.5 cm. | paper |

- Flag: Hemoglobin unit not stated by the release or its paper; the value comes from the device specification, a software convention or a test on the data (see Confidence), not from the dataset.
- Sampling frequency (Hz): csv time column steps 0.123 s; loadcheck sfreq 8.1318.

## Known issues

- HbT is kept in a second SNIRF data block (/nirs/data2); MNE-Python reads HbO/HbR only.
- Paper/report check, placement.n_sources: the paper states 40 (doi:10.3389/fpsyt.2025.1518762, page 4, paragraph 19); the deposited data show 134. The data were kept as released (raw data are the reference).
- Paper/report check, placement.n_detectors: the paper states 40 (doi:10.3389/fpsyt.2025.1518762, page 4, paragraph 19); the deposited data show 134. The data were kept as released (raw data are the reference).
- Paper/report check, participants.n: the paper states 33 (doi:10.3389/fpsyt.2025.1518762, page 3, paragraph 15); the deposited data show 47 (match note: 14 first-episode psychosis patients + 19 typical controls in the paper; the release has 47 subjects). The data were kept as released (raw data are the reference).

## Optode positions

- The converted recording files carry no optode positions. Probe layouts or positions kept in other files of the release (for example probeInfo.mat or layout files) are not converted; optodes.tsv lists the optodes with n/a coordinates.
- Census position class: (e) none.

## Events

- 2599 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- Events are the non-zero codes of the trigger column (README: 'The main ones relevant to the data set are those with a trigger value >0 and < 3000, which indicates the onset of the stimulus'). Observed codes: 1088 (six per run, in pairs about 9 s apart), 2 (first row, t = 0) and 1090 (one run). The release does not define the individual codes or whether the second mark of a pair ends a block; durations are n/a.

## Known gaps

- README: only trigger values >0 and <3000 are stimulus onsets; every non-zero trigger code is written as an event with its code as trial_type.
- first row (time 0) holds a trigger code and mostly zero Hb values, kept as exported.
- channel positions are in fnirs_<class>_<id>_xyz.csv (MNI), not converted; openface and EEG csv files are excluded.
- README says Condition 4 is 'Diverted Gaze and Positive Movie' in one list and 'DIVERT + NEGATIVE' in another; task label is taken from the file name (Divert_Negative).
- subject label keeps the TD/FEP group (TD_nn, FEP_nn).
- some channels are NaN for the whole recording in the source (e.g. channel 131 in sub-FEP01 DirectNegative run-1), kept as exported.
- HbT channels are in a second SNIRF data block (/nirs/data2, same time vector); readers that load only /nirs/data1 (MNE-Python) see HbO/HbR only. channels.tsv lists all channels (HbT as MISC).

## Code and quality checks

- code/conversion/: the conversion code and the inputs kept for this copy. It cannot be re-run from this repository alone: the release files must be downloaded from https://doi.org/10.5061/dryad.gxd2547xn, and one input table (census_measure.json) is not included.
- code/processing/: fNIRS processing script (`python code/processing/fnirs_pipeline.py --config code/processing/config.py`), see code/processing/README. The files already hold HbO/HbR, so the optical density, scalp-coupling and Beer-Lambert steps are skipped (hb_already = True in config.py).
- code/qc/: channel layout is consistent, with 32 outlier recordings. The unit check flags all 373 recordings: read as mM.cm, the values are larger than expected for haemoglobin changes.
- Treat the haemoglobin unit as uncertain. The release and the paper do not state it; mM.cm in channels.tsv comes from the manufacturer's brochure. Do not rely on absolute amplitudes.

## Paper and verification

- Paper: Rahul Singh (first author) (2025). Deep multimodal representations and classification of first-episode psychosis via live face processing. Frontiers in Psychiatry. https://doi.org/10.3389/fpsyt.2025.1518762
- Association with this dataset: confirmed (data statement: raw data at Dryad doi 10.5061/dryad.gxd2547xn / deposit ReferencesAndLinks https://doi.org/10.5061/dryad.gxd2547xn and doi 10.3389/fpsyt.2025.15 ; N: 14 FEP patients + 19 typical controls analysed / deposit 47 sub-* folders, 373 recordings (release README: TD 01-31, FEP 01-21, gaps = discarded for motion); task: live face gaze (direct / diverted) with positive / negative movie clips / deposit TaskName DirectPositive, DivertNegative, DivertPositive, DirectNegative; device: Shimadzu LABNIRS, 8.13 Hz, 780/805/830 nm, 40 emitters + 40 detectors, 134 channels / deposit 8.13008 Hz table export, 134 channels per file; authors: Singh R, ..., Hirsch J, Krishnaswamy S (Yale) / deposit Authors: Hirsch, Joy; Sing, Rahul; Zhang, Yanlei; Bhaskar, Dhananjay; Srihari, Vinod; Tek, Cenk ).
- The paper was compared with an earlier version of this deposit; the results are summarised in the points below.
- Agrees (2): device.sampling_rate_hz (8.13); placement.n_channels (134).
- Filled in from the paper (4): CapManufacturersModelName = custom in *_nirs.json (373 files) (doi:10.3389/fpsyt.2025.1518762, page 4, paragraph 20); Manufacturer = Shimadzu in *_nirs.json (373 files) (doi:10.3389/fpsyt.2025.1518762, page 4, paragraph 19); ManufacturersModelName = LABNIRS in *_nirs.json (373 files) (doi:10.3389/fpsyt.2025.1518762, page 4, paragraph 19); EthicsApprovals in dataset_description.json (doi:10.3389/fpsyt.2025.1518762, sections 2.1.1 and Ethics statement).
- Stated by the paper, not in the BIDS metadata of this deposit (not written into data or participant files) (7): device.wavelengths_nm (780, 805, 830); placement.sd_distance_mm (27.5, 30); placement.regions (frontal lobe, parietal lobe, temporal lobe, occipital lobe); participants.age_mean (FEP: 24.2; controls: 25.1); participants.age_sd (FEP: 4.1; controls: 9); participants.age_unit (years); participants.population (adults, patients: first-episode psychosis).
- Disagrees (3): placement.n_sources: deposit 134, paper 40; placement.n_detectors: deposit 134, paper 40; participants.n: deposit 47, paper 33. The data were kept; see Known issues.
- Ethics (paper): see the Licence and ethics section.

## Overlap, identical recordings and missing values (checked 2026-11-28)
- Identical recordings inside this dataset: 1 groups (2 files) hold exactly the same data values under different labels (for example sub-FEP04_task-DivertPositive_run-1 = sub-FEP04_task-DivertPositive_run-2); all groups are listed in code/identical_recordings.tsv. The converter writes one output per source file and compared every output with its source file (equal), so these files have identical content in the release; which label is the right one is not known.
## SNIRF container notes
- Optode positions are stored as NaN in the SNIRF probe: the conversion kept only positions stored inside the original recording files, and these carried none (earlier versions of these files held zeros, which are not positions). Positions kept elsewhere in the original release (for example probe or layout files) may still be recovered.
- All 373 files open with `mne.io.read_raw_snirf` (MNE-Python 1.13.2) and pass the pysnirf2 validator; the data arrays are identical to the previous version.

## Source files not included in this release

The release consists of data.tar.gz (fNIRS, EEG and OpenFace files) and README.md. Neither is part of this repository; both are available at https://doi.org/10.5061/dryad.gxd2547xn.

## Per-recording channel counts and sampling rates

- **Participants & recordings:** `47` participants (`sub-TD*` and `sub-FEP*`) and `373` Shimadzu SNIRF recordings across `4` tasks (`DirectNegative`, `DirectPositive`, `DivertNegative`, `DivertPositive`) sampled at `8.13` Hz.
- **Channels per recording:** `402` channels per SNIRF recording (`134` `NIRSCWHBO`, `134` `NIRSCWHBR`, and `134` `MISC`/HbT channels).

## Directory layout

- `dataset_description.json`, `README`, `CHANGES`, `LICENSE`, `participants.tsv`, `participants.json`, `task-DirectNegative_events.json`, `task-DirectPositive_events.json`, `task-DivertNegative_events.json`, `task-DivertPositive_events.json`: BIDS root metadata, task event sidecars, and official `CC0-1.0` license text.
- `sub-FEP01/` .. `sub-FEP21/` (`18` FEP folders, excluding `sub-FEP03, sub-FEP06, sub-FEP10`) and `sub-TD01/` .. `sub-TD31/` (`29` TD folders, excluding `sub-TD07, sub-TD16`; `47` participant folders total, `sub-*/nirs/`): `373` `*_nirs.snirf` recordings (`402` channels at `8.13` Hz) and BIDS sidecars.
- `derivatives/neuralreport/`: automated quality-control derivative (`README.md`, `dataset_description.json`, `report.html`, `summary.json`).
- `code/`: BIDS conversion and curation scripts.

## Scope of release and unit notes

- **fNIRS-only release:** `data.tar.gz` and its concurrent EEG and OpenFace files are excluded from this fNIRS-only BIDS release; the original `sourcedata/` folder was removed on 2026-12-25 and remains available at the upstream DOI listed in `SourceDatasets`.
- **Hemoglobin unit uncertainty:** Hemoglobin units are declared from the manufacturer brochure; automated QC flags implausibly large magnitudes across the 373 recordings, so users should verify signal scaling prior to quantitative modeling.

## Source conversion completeness and duplicate pair

- **Omitted non-empty source recording:** This repository contains **373 converted BIDS SNIRF recordings**. One non-empty upstream recording — **participant TD14, Direct Negative, run 1 (2.0 MB in the source)** — was not converted into this release and remains available from the upstream source dataset; the other 42 unconverted source files are empty and are intentionally omitted.
- **Identical source pair:** Two recordings — **participant FEP04, Divert Positive, run 1 and run 2** — are byte-identical in this release; they are also identical in the upstream source dataset (not a conversion error).
