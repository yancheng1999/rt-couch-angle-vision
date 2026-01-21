# rt-couch-angle-vision

This repository provides the experimental code and (if permitted) the associated data for reproducing the results of our work on machine-vision–based rotation-angle measurement for treatment couch positioning in precise radiotherapy.

The pipeline combines (i) a fixed Maximum Eight-Direction Smoothing (MEDS) preprocessing strategy, (ii) a U-Net–based segmentation model for detecting thermoplastic-mask patch markers, and (iii) geometric fitting for rotation-angle estimation.

---

## Repository Structure

> The folder names below are written in a generic form. Please keep the internal folder structure unchanged after cloning.

- `src/` or `mv-rotation-angle-measurement/`  
  Main source code (MATLAB scripts/functions) for preprocessing, segmentation, fitting, and angle estimation.
- `data/`  
  Experimental data used in this study (if included in this public release).
- `models/` (optional)  
  Trained model weights/checkpoints (if included). Large files may be managed via Git LFS.
- `results/` (optional)  
  Example outputs, figures, or intermediate results (if provided).
- `scripts/` (optional)  
  Convenience scripts to run demo or batch evaluation.

> If your repository uses different folder names, you may update this section accordingly.

---

## Requirements

- **MATLAB** (Version: *e.g., R2021b/R2022a; please specify*)
- Recommended MATLAB toolboxes (depending on your implementation):
  - Image Processing Toolbox
  - Computer Vision Toolbox
  - Deep Learning Toolbox (if U-Net training/inference is performed in MATLAB)

> If you use Python for training/inference (e.g., PyTorch), add a Python environment section; otherwise, MATLAB alone is sufficient.

---

## Quick Start

### 1) Clone the repository

```bash
git clone https://github.com/yancheng1999/rt-couch-angle-vision.git
cd rt-couch-angle-vision
