# FMD Jupyter Notebook

This repository contains Python analysis code and Jupyter notebooks for a dissertation project focused on neural network modeling with uncertainty quantification for flank and weld analysis.

## Project Contents

- **notebooks/**: Jupyter notebooks for experimental analysis and model development
  - `flank_ann_w_unc.ipynb`: Flank analysis with artificial neural networks and uncertainty estimation
  - `weld_ann_w_unc.ipynb`: Weld analysis with artificial neural networks and uncertainty estimation
- **data/**: Data files for experiments
- **pyproject.toml**: Python project configuration with dependencies managed via `uv`

## Requirements

- Python >= 3.12
- Key dependencies: TensorFlow, scikit-learn, pandas, numpy, matplotlib

## Package Management

When adding new Python packages to the project, always use `uv add <package-name>` to install and update dependencies. This ensures all packages are properly tracked in `pyproject.toml` and the uv lock file.

## Getting Started

Follow these steps in order:

1. Open the project in VS Code.
2. Run the Podman preflight check in a terminal before reopening the workspace in the devcontainer:
```bash
bash .devcontainer/check-podman.sh
```
3. In VS Code, open the Command Palette and select: `Dev Containers: Reopen in Container`. 
(Quick key: Cmd + Shift + P)
4. Wait for the container to finish building.
