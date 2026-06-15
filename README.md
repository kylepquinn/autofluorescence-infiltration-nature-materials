# Cellular Infiltration Quantification in TrAPs Sponges

This repository contains a MATLAB script used to quantify cellular infiltration and tissue integration from in vivo images of TrAPs sponges. 

## Associated Publication
This code was developed to accompany the following paper:

> **Force-responsive biomaterials promote tissue repair via harvesting and cell-activated delivery of endogenous growth factors in vivo and ex vivo**

## Description
The script processes normalized and registered image stacks to evaluate autofluorescence produced by the tissue surrounding an implanted sponge. 
* It utilizes the Second Harmonic Generation (SHG) signal produced by collagen to develop a convex hull mask that encloses the sponge's boundaries.
* It calculates the mean fluorescence intensity detected at 525 nm emission (green channel) within that convex hull.

## Requirements
* **MATLAB** 
* **Image Processing Toolbox** (required for the `imgaussfilt` and `bwconvhull` functions).

## Usage and Input Data
Before running the script, you must update the `maindir` variable (currently set to `\\batty\scarif\Marcos\7. Collaborations\TrAPs\In Vivo\In Vivo Sponge Center`) to point to your local data directory.

The script expects a nested directory structure containing normalized and registered TIFF images:
* `855GreenNormReg.TIFF` (Green channel)
* `855UVNormReg.TIFF` (UV/SHG channel)

## Outputs
For each processed Region of Interest (ROI) folder, the script generates and saves the following within that same directory:
1.  **Data Table:** `[ImageStack]_[ROI]_data.csv` containing the mean TPEF within the hull (`greenhull`) and the noise floor of the green channel (`greenmin`).
2.  **SHG Mask:** `shgMask.TIFF` (the blurred and thresholded SHG image).
3.  **Convex Hull Mask:** `shgcHull.TIFF` (the resulting mask enclosing the sponge).

## Authors and Support
* **Written by:** Marcos Rodriguez (mmr021@uark.edu)
* **Maintained by:** Kyle Quinn (kyle.quinn@tufts.edu)
* **Affiliation:** Quantitative Optical Imaging Laboratory (Quinn Lab), Tufts University, Medford, MA 02144
