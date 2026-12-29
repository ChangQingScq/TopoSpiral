<p align="center">
  <img src="assets/logo.png" alt="DexArcRobot 灵弧机器人 logo" width="240">
</p>

<p align="center">
  <img src="assets/lable.png" alt="DexArcRobot · 灵弧机器人" width="600">
</p>

# Topology-Preserving Scalar Field Optimization for Boundary-Conforming Spiral Toolpaths on Multiply Connected Freeform Surfaces

This repository contains the core implementation of the methods presented in our paper, “Topology-Preserving Scalar Field Optimization for Boundary-Conforming Spiral Toolpaths on Multiply Connected Freeform Surfaces.”

This project is developed by DexArcRobot (灵弧机器人), a research team at Huazhong University of Science and Technology (HUST), led by Prof. Han Ding and Prof. Xiaojian Zhang. Dr. Changqing Shen is responsible for algorithm implementation and software development.

Our research focuses on robotic machining, geometric computing, and motion planning. We apply geometric methods and optimization algorithms to improve the efficiency and quality of machining complex surfaces.

By sharing our research code, we aim to support reproducible research, academic exchange, and engineering applications. We welcome researchers and developers to build upon, extend, and improve this work.

## Requirements

- MATLAB R2025b or later.
- **Deep Learning Toolbox** for automatic differentiation (`dlarray`, `dlfeval`, and `dlgradient`) and row normalization (`normr`).
- [STLTools](https://au.mathworks.com/matlabcentral/fileexchange/51200-stltools) for `stlRead`. Version 1.1.0 is included in [thirdParty](thirdParty/).

## Run the demo

Set the MATLAB current folder to the repository root, which contains [Demo.m](Demo.m). Extract STLTools once if it is not already on your MATLAB path:

```matlab
unzip('thirdParty/stltools-1.1.0.zip', 'thirdParty')
```

Run `Demo` from the same folder. The script adds the project folders to the MATLAB path and loads `Input/headlight.stl`. On macOS or Linux, set `modelPath` in `Demo.m` to `fullfile('Input', 'headlight.stl')`.

The default demo runs on the CPU. If MATLAB cannot find `isgpuarray`, comment out `isgpuarray(loss)` in the local `modelGradients` function in `Demo.m`. This line only prints whether the loss is stored on a GPU.

## License

This project is licensed under the [MIT License](LICENSE).
