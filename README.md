# Code and Data for "Multi-Joint Motions via Customizable Membrane-Shell Origami"

  This repository contains the MATLAB code and experimental data supporting the theoretical model and characterizations
  reported in the paper.

  ## Requirements
  - MATLAB (Signal Processing Toolbox required for fir1 and smooth functions)

  ## Code
  Recommended run order: dealya.m -> dealwan.m -> dealniu.m -> jingliya.m -> jingwan.m -> jingliniu.m
  - dealya.m / dealwan.m / dealniu.m: interpolate and filter the raw pressure-displacement/angle data, generating the
  workspace variables qisp2, yasp, wansp and niusp used by the static model scripts
  - jingliya.m / jingwan.m / jingliniu.m: static energy model for compression, bending and torsion, producing the
  theoretical curves in Figures 4A-4C
  - dynamicmodeltry.m / dynamicwantry.m: dynamic correction model (Supplemental Note S3)
  - datalength*.m / datathicness*.m / thickness06.m: processing of the crease stiffness test data
  - Scripts in qipan82mm/: checkerboard-based displacement and pose measurement

  ## Data
  - Files 1226/compression, bending, bendingk and torsion: model validation data for Figures 4A-4C
  - length2.xlsx and data.xlsx: crease width series (2.2/2.0/1.8 mm), Figure 4F
  - datathickness.xlsx / thickness.xlsx: crease thickness series
  - ExportAll folders: raw exports of the Keysight 34470A instrument during the basic force tests
  - TPU单轴测试数据.xlsx: uniaxial tension data of the TPU films
