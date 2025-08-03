# Image_processing-using-verilogHDL-And-Matlab
FPGA-based image processor: Loads an RGB image, resizes to 8×8, processes each pixel on FPGA (Verilog) to generate binary output, and reconstructs it using MATLAB. Enables basic object detection or thresholding for hardware-accelerated image classification tasks.
🖼️ FPGA-Based Binary Image Processing System

This project demonstrates a complete hardware-software pipeline for image processing on FPGA using Verilog HDL and MATLAB. It reads an RGB image, resizes it to 8×8, processes it through a Verilog-based FPGA module to generate binary output (based on intensity thresholding), and reconstructs the binary image in MATLAB for visual comparison.

📌 Features

✅ RGB image loading and resizing in MATLAB

✅ Conversion of image pixels to binary format using threshold logic

✅ HDL simulation using Xilinx Vivado

✅ TCL-based data output from Verilog simulation

✅ Reconstruction and visualization of binary output in MATLAB

✅ Pixel-accurate comparison between original, resized, and processed images

💠 Tools & Technologies

Tool

Purpose

MATLAB

Image preprocessing & visualization

Vivado

HDL simulation & synthesis

Verilog HDL

Hardware design for binary threshold logic

TCL Console

Extracting simulation output

🧠 Project Overview

1. Image Preprocessing (MATLAB)

Load any RGB image

Resize to 8×8

Save pixel data (R, G, B) to a text file

Visualize original and resized versions

2. FPGA Simulation (Vivado)

Verilog code reads RGB pixel data

Applies thresholding logic:

Output = 1 if pixel_intensity > THRESHOLD else 0

Generates 1-bit binary output per pixel

3. Post-Processing (MATLAB)

Load binary output from TCL console

Reconstruct 8×8 binary image

Compare with original and resized RGB image

📸 Sample Outputs

Original Image

Resized 8×8

Processed Binary







(Replace with actual screenshots)

📂 File Structure

📁 project-root/
🗄 verilog/
    └— image_processor.v
🗄 matlab/
    ├— preprocess_image.m
    ├— reconstruct_binary.m
    └— process_text.txt
🗄 images/
    ├— original.jpg
    ├— resized.jpg
    └— binary.jpg
README.md

🚀 Future Enhancements

🔄 Add grayscale or Sobel edge detection in Verilog

📷 Interface with a live camera module (e.g., OV7670)

🔍 Integrate adaptive thresholding (Otsu or dynamic)

🧹 Expand from 8×8 to full-resolution streaming image

🤝 Contribution

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

📜 License

This project is licensed under the MIT License.
