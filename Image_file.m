clc; clear all; close all;

%% Step 1: Load Original RGB Image
original_path = 'C:\Users\nagai\OneDrive\Documents\MATLAB\matlabimage.jpg';
orig_img = imread(original_path);

% Resize original to 8x8 using NEAREST (preserve color blocks)
resized_rgb = imresize(orig_img, [8 8], 'nearest');

% For display, scale up original and resized images to 256x256
orig_display = imresize(orig_img, [256 256], 'bilinear');
resized_display = imresize(resized_rgb, [256 256], 'nearest');

%% Step 2: Load Binary Output from text file
data = load('C:\Users\nagai\Downloads\process_text.txt');
binary_output = data(:, 4);

% Pad if less than 64 pixels
if length(binary_output) < 64
    binary_output(end+1:64) = 0;
end

% Reshape into 8x8 binary mask
binary_img = reshape(binary_output, [8 8]);

% Resize binary image to 256x256 for visualization
binary_display = imresize(binary_img, [256 256], 'nearest');

%% Step 3: Display All Three Images
figure;

subplot(1,3,1);
imshow(orig_display);
title('Original Image (RGB)');

subplot(1,3,2);
imshow(resized_display);
title('Resized RGB Image (8x8 → 256x256)');

subplot(1,3,3);
imshow(binary_display, []);
colormap(gray);
title('Binary Output from FPGA');




