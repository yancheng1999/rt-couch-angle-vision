# rt-couch-angle-vision

This repository provides the experimental code and (if permitted) the associated data for reproducing the results of our work on machine-vision–based rotation-angle measurement for treatment couch positioning in precise radiotherapy.

The overall workflow consists of (i) a fixed Maximum Eight-Direction Smoothing (MEDS) preprocessing strategy, (ii) a U-Net–based segmentation step for detecting thermoplastic-mask patch markers, and (iii) geometric fitting for rotation-angle estimation.

> Important note on reproducibility: This repository **does NOT include the U-Net implementation and/or pretrained weights**. To reproduce the full pipeline described in the manuscript, readers should **download or implement U-Net independently** (e.g., using MATLAB Deep Learning Toolbox or a Python framework such as PyTorch/TensorFlow), then run inference to obtain segmentation masks, which are subsequently used by the geometric fitting and angle estimation code in this repository.

---

## Repository Structure

> The folder names below are written in a generic form. Please keep the internal folder structure unchanged after cloning.

- `src/` or `mv-rotation-angle-measurement/`  
  Main source code (MATLAB scripts/functions) for preprocessing, fitting, and rotation-angle estimation.
- `data/`  
  Experimental data used in this study (if included in this public release).
- `models/` (optional)  
  Trained model weights/checkpoints (if included). Large files may be managed via Git LFS.
- `results/` (optional)  
  Example outputs or intermediate results (if provided).
- `scripts/` (optional)  
  Convenience scripts to run demo or batch evaluation.

> If your repository uses different folder names, you may update this section accordingly.

---

## Requirements

- **MATLAB** (Version: *e.g., R2021b/R2022a; please specify*)
- Recommended MATLAB toolboxes (depending on your implementation):
  - Image Processing Toolbox
  - Computer Vision Toolbox

### Optional (for the U-Net segmentation step)

The U-Net segmentation component mentioned in the manuscript is **not provided in this repository**. If you would like to reproduce the segmentation stage, please prepare a U-Net implementation by yourself. Options include:

- **MATLAB**: Deep Learning Toolbox + your own U-Net training/inference scripts, or MATLAB examples adapted to your data.
- **Python**: any public U-Net implementation (PyTorch/TensorFlow) with compatible input/output processing.

In all cases, the segmentation stage should output **marker masks** (binary or probability maps) that can be consumed by the subsequent geometric fitting and angle estimation code in this repository.

---

## Quick Start

### 1) Clone the repository

```bash
git clone https://github.com/yancheng1999/rt-couch-angle-vision.git
cd rt-couch-angle-vision
