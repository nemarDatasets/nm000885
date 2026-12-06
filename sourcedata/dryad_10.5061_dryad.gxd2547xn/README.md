# Deep multimodal representations and classification of first-episode psychosis via live face processing

This readme file was generated on 2025-02-18 by Rahul Singh

## GENERAL INFORMATION

Author Information
Name: Rahul Singh
Institution: Yale University
Email: [r.singh@yale.edu](mailto:r.singh@yale.edu)

Principal Investigator Information
Name: Joy Hirsch
ORCID: 0000-0002-1418-6489
Institution: Yale School of Medicine
Email: [joy.hirsch@yale.edu](mailto:joy.hirsch@yale.edu)

Principal Investigator Information
Name: Smita Krishnaswamy
Institution: Wu Tsai Institute, Yale University
Email: [smita.krishnaswamy@yale.edu](mailto:smita.krishnaswamy@yale.edu)

Author/Alternate Contact Information
Name: J. Adam Noah
ORCID: 0000-0001-9773-2790
Institution: Yale School of Medicine
Email: [adam.noah@yale.edu](mailto:adam.noah@yale.edu)

Date of data collection: Approximate collection dates are  2022-01 through 2025-02.

## SHARING/ACCESS INFORMATION

Recommended citation for this dataset:
Hirsch, Joy; Sing, Rahul; Zhang, Yanlei et al. (2025). Deep multimodal representations and classification of first-episode psychosis via live face processing [Dataset]. Dryad. [https://doi.org/10.5061/dryad.gxd2547xn](https://doi.org/10.5061/dryad.gxd2547xn) 

## DATA & FILE OVERVIEW

2) this README.md file; and 3) FileList.csv, which is a list of files in the zipped data folder.

During data collection, subjects completed data recording on a single visit with a human partner.

#### File List:

The types of files included are briefly listed below. For full details on names and details specific to each file, see the DATA-SPECIFIC INFORMATION section.

* FNIRS data files: csv files containing oxyhemoglobin, deoxyhemoglobin, and total concentration for each channel at each time point. Data were collected with a 6msec sample time per channel.
* FNIRS channel location files: csv file containing MNI coordinates for each fNIRS channel.
* EEG data files: csv files containing scalp voltage for each channel, at a sampling rate of 256 Hz.
* EEG channel location files: csv file containing the MNI coordinates for each EEG channel.
* Facial Action Units data files:

File names follow a format indicating subject type, condition, and run. The format for each file name is included in the DATA-SPECIFIC INFORMATION section.

For each visit, there are four conditions consisting of a total of 24 events.
Condition 1 = Direct Gaze and Positive Movie
Condition 2 = Direct Gaze and Negative Movie
Condition 3 = Diverted Gaze and Positive Movie
Condition 4 = Diverted Gaze and Positive Movie

In all cases, the stimulus is a view of the partner’s face, enabled by the smart glass divider between the participant and the partner turning transparent.

## DATA-SPECIFIC INFORMATION

FileList.csv is an organizational table indicating which files are present.

* Each column corresponds to a subject.
* Each row corresponds to a file.
* Values in the table are binary indicating the presence or absence of each file for each subject.

For all file names, the following are used as placeholders:

* SUBJECTCLASS indicates the type of subject, which can be either a TD (typically developed) individual or a FEP (First Episode Psychosis) patient.
* SUBJECTID indicates the subject number. For TD, it ranges from 01 to 31, and for FEP patients it ranges from 01 to 21. Note that the missing numbers indicate that there were excessive motion artifacts and we had to discard the corresponding recordings.
* GAZETYPE can be DIRECT or DIVERT indicating direct gaze or diverted gaze
* MOVIETYPE can be POSITIVE or NEGATIVE indicating if the stimulus is watching a positively-valenced movie or a negatively-valenced movie.
* CONDITION can be 1, 2, 3, or 4, corresponding with DIRECT + POSITIVE, DIRECT + NEGATIVE, DIVERT + POSITIVE, and DIVERT + NEGATIVE conditions, respectively.
* RUNID is either the first or second run and can be either 1 or 2.

#### fNIRS data

The format of the name of fNIRS files:
fnirs_SUBJECTCLASS_SUBJECTID_GAZETYPE_MOVIETYPE_RUNID.csv

A description of the contents of fNIRS files:

* Each row is a sample.
* Column 1 is time in seconds.
* Column 2 is trigger. There are two types of triggers in the files. The main ones relevant to the data set are those with a trigger value >0 and < 3000, which indicates the onset of the stimulus.
* Column 3 is empty (no information)
* Column 4 is the oxyhemoglobin concentration of ch1.
* Column 5 is the de-oxyhemoglobin concentration of ch1.
* Column 6 is the total oxyhemoglobin concentration of ch1.
* Column 7 is the oxyhemoglobin concentration of ch2.
* Column 8 is the de-oxyhemoglobin concentration of ch2.
* \[...]
* The final column is the total oxyhemoglobin concentration of ch134.

Columns indicated by […] continue in the pattern of three columns per channel corresponding to oxyhemoglobin, de-oxyhemoglobin, and total-oxyhemoglobin concentration in that order. There are a total of 134 channels.

The format of the name of fNIRS channel location files:
fnirs_SUBJECTCLASS_SUBJECTID_xyz.csv

A description of the contents of fNIRS channel location files:

* Columns 1, 2, and 3 correspond to the MNI X – Y – Z coordinates, respectively.
* Rows correspond to 134 channels, 134 rows for 134 channels

#### EEG data

The format of the name of EEG data files:
EEG_SUBJECTCLASS_SUBJECTID_EEGdata.csv

A description of the contents of EEG data files:

* Columns correspond to EEG channels.
* Rows correspond to samples, at a sample rate of 256hz.

The format of the name of EEG channel location files:
EEG_SUBJECTCLASS_SUBJECTID_EEGxyz.csv

A description of the contents of EEG channel location files:

* Columns 1, 2, and 3 correspond with MNI X – Y – Z coordinates, respectively.
* Rows correspond with channels. Channel names are, in row order: fp1, fp2, af3, af4, f7, f3, fz, f4, f8, fc5, fc1, fc2, fc6, t7, c3, cz, c4, t8, cp5, cp1, cp2, cp6, p7, p3, pz, p4, p8, po3, po4, o1, oz, and o2.

The format of the name of the EEG event file:
EEG_SUBJECTCLASS_SUBJECTID_EEGevent.csv

A description of the contents of EEG event files:

* Rows correspond to each event.
* Column 1 is the sample number (EEG sampling rate is 256 Hz)
* Column 2 is the condition, using the following legend.
  1 = Direct Gaze and Positive Movie
  2 = Direct Gaze and Negative Movie
  3 = Diverted Gaze and Positive Movie
  4 = Diverted Gaze and Positive Movie

#### Facial Action Units data

The format of the name of the eye tracking data file:
openface_SUBJECTCLASS_SUBJECTID_GAZETYPE_MOVIETYPE_RUNID.csv

A description of the contents of openface files:

* Rows correspond to samples
* Please see the first row for the facial landmark locations and action units.

## References

Delorme, A., & Makeig, S. (2004). EEGLAB: an open-source toolbox for analysis of single-trial EEG dynamics including independent component analysis. Journal of Neuroscience Methods, 134(1), 9–21.
Dravida, S., Noah, J. A., Zhang, X., & Hirsch, J. (2020). Joint Attention During Live Person-to-Person Contact Activates rTPJ, Including a Sub-Component Associated With Spontaneous Eye-to-Eye Contact. Frontiers in Human Neuroscience, 14. [https://doi.org/10.3389/fnhum.2020.00201](https://doi.org/10.3389/fnhum.2020.00201)
Eggebrecht, A. T., White, B. R., Ferradal, S. L., Chen, C., Zhan, Y., Snyder, A. Z., Dehghani, H., & Culver, J. P. (2012). A quantitative spatial comparison of high-density diffuse optical tomography and fmri cortical mapping. Neuroimage, 61(4), 1120–1128. [https://doi.org/10.1016/j.neuroimage.2012.01.124](https://doi.org/10.1016/j.neuroimage.2012.01.124)
Hirsch, J., Zhang, X., Noah, J. A., Dravida, S., Naples, A., Tiede, M., Wolf, J. M., & McPartland, J. C. (2022). Neural correlates of eye contact and social function in autism spectrum disorder. PLOS ONE, 17(11), e0265798. [https://doi.org/10.1371/journal.pone.0265798](https://doi.org/10.1371/journal.pone.0265798)
Hirsch, J., Zhang, X., Noah, J. A., & Ono, Y. (2017). Frontal, temporal, and parietal systems synchronize within and across brains during live eye-to-eye contact. NeuroImage, 157, 314–330. [https://doi.org/10.1016/j.neuroimage.2017.06.018](https://doi.org/10.1016/j.neuroimage.2017.06.018)
Kelley, M., Noah, J. A., Zhang, X., Scassellati, B., & Hirsch, J. (2021). Comparison of human social brain activity during eye-contact with another human and a humanoid robot. Frontiers in Robotics and AI.
Noah, J. A., Ono, Y., Nomoto, Y., Shimada, S., Tachibana, A., Zhang, X., Bronner, S., & Hirsch, J. (2015). fMRI Validation of fNIRS Measurements During a Naturalistic Task. Journal of Visualized Experiments : JoVE, 100. [https://doi.org/10.3791/52116](https://doi.org/10.3791/52116)
Noah, J. A., Zhang, X., Dravida, S., Ono, Y., Naples, A., McPartland, J. C., & Hirsch, J. (2020). Real-time eye-to-eye contact is associated with cross-brain neural coupling in angular gyrus. Frontiers in Human Neuroscience, 14, 19. [https://doi.org/10.3389/fnhum.2020.00019](https://doi.org/10.3389/fnhum.2020.00019)
Okamoto, M., & Dan, I. (2005). Automated cortical projection of head-surface locations for transcranial functional brain mapping. Neuroimage, 26(1), 18–28. [https://doi.org/10.1016/j.neuroimage.2005.01.018](https://doi.org/10.1016/j.neuroimage.2005.01.018)
Parker, T. C., Zhang, X., Noah, J. A., Tiede, M., Scassellati, B., Kelley, M., McPartland, J., & Hirsch, J. (2023). Neural and visual processing of social gaze cueing in typical and ASD adults. medRxiv, 2023.01. 30.23284243.
Ye, J. C., Tak, S., Jang, K. E., Jung, J., & Jang, J. (2009). NIRS-SPM: Statistical parametric mapping for near-infrared spectroscopy. NeuroImage, 44(2), 428–447. [https://doi.org/10.1016/j.neuroimage.2008.08.036](https://doi.org/10.1016/j.neuroimage.2008.08.036)
Baltrušaitis, Tadas, Peter Robinson, and Louis-Philippe Morency. "Openface: an open source facial behavior analysis toolkit." 2016 IEEE winter conference on applications of computer vision (WACV). IEEE, 2016.