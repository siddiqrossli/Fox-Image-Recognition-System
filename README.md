<div align="center">

# Fox Image Recognition System

A MATLAB desktop app that identifies the species of fox in a photo using a trained convolutional neural network.

<img src="https://skillicons.dev/icons?i=matlab" alt="MATLAB" />

</div>

## Overview

The app loads a trained deep learning model, lets the user pick a photo and predicts which of four fox species it shows. The image dataset used for the project is included, so the work can be checked or extended.

**Classes:** Arctic Fox, Fennec Fox, Gray Fox, Red Fox

## Features

- Load any image from disk and preview it in the app.
- Classify the image with one click and show the predicted species.
- Clear error messages when the model file is missing or no image has been loaded.
- Dataset of 120 images, 30 per class, in `FoxImages.zip`.

## Tech stack

| Area | Tools |
| :--- | :--- |
| Language | MATLAB |
| Model | Convolutional neural network trained with Deep Learning Toolbox, saved as `FoxClassifier.mat` |
| Interface | MATLAB figure with `uicontrol` buttons |

## Getting started

### Prerequisites

- MATLAB with Deep Learning Toolbox and Image Processing Toolbox

### Run the app

1. Clone the repository and open its folder in MATLAB, so `FoxClassifier.mat` is in the current folder.
2. Run:

   ```matlab
   FoxRecognitionApp
   ```

3. Click **Load Image**, choose a fox photo, then click **Classify**.

Images are resized to 227 × 227 pixels before classification. To test with the dataset, unzip `FoxImages.zip` and pick any image from it.

## Project structure

```text
.
├── FoxRecognitionApp.m   # App: load an image and classify it
├── FoxClassifier.mat     # Trained network (trainedNet)
└── FoxImages.zip         # Dataset: 4 classes × 30 images
```

## Author

**Muhamad Siddiq Rossli** · [Portfolio](https://siddiqrossli.vercel.app/) · [GitHub](https://github.com/siddiqrossli)
