originalImage = imread('C:\Users\Poorvaja\OneDrive\Desktop\DIPimage.jpg'); % Replace with your image file
grayImage = rgb2gray(originalImage); % Convert to grayscale if necessary
noisyImage = imnoise(grayImage, 'salt & pepper', 0.02); % 2% noise
gaussianFiltered = imgaussfilt(noisyImage, 2); % Standard deviation of 2
medianFiltered = medfilt2(noisyImage);
wienerFiltered = wiener2(noisyImage, [5 5]); % Neighborhood size 5x5
figure;
subplot(2, 2, 1);
imshow(grayImage);
title('Original Image');
subplot(2, 2, 2);
imshow(noisyImage);
title('Noisy Image');
subplot(2, 2, 3);
imshow(gaussianFiltered);
title('Gaussian Filtered');
subplot(2, 2, 4);
imshow(medianFiltered);
title('Median Filtered');
% Optionally add a subplot for the Wiener Filter
figure;
imshow(wienerFiltered);
title('Wiener Filtered');
img = imread('C:\Users\Poorvaja\OneDrive\Desktop\DIPimage.jpg');  % Load your image
img_gray = rgb2gray(img);         % Convert to grayscale if it’s in color
% Original image
img_original = img_gray;

% Gaussian noise
img_gaussian = imnoise(img_gray, 'gaussian', 0, 0.01);  % Mean = 0, Variance = 0.01

% Salt & Pepper noise
img_salt_pepper = imnoise(img_gray, 'salt & pepper', 0.02);  % 2% of pixels
% Sobel
edges_sobel_original = edge(img_original, 'Sobel');
edges_sobel_gaussian = edge(img_gaussian, 'Sobel');
edges_sobel_sp = edge(img_salt_pepper, 'Sobel');

% Prewitt
edges_prewitt_original = edge(img_original, 'Prewitt');
edges_prewitt_gaussian = edge(img_gaussian, 'Prewitt');
edges_prewitt_sp = edge(img_salt_pepper, 'Prewitt');

% Roberts
edges_roberts_original = edge(img_original, 'Roberts');
edges_roberts_gaussian = edge(img_gaussian, 'Roberts');
edges_roberts_sp = edge(img_salt_pepper, 'Roberts');

% Canny
edges_canny_original = edge(img_original, 'Canny');
edges_canny_gaussian = edge(img_gaussian, 'Canny');
edges_canny_sp = edge(img_salt_pepper, 'Canny');
figure;

% Original image results
subplot(4, 4, 1), imshow(img_original), title('Original Image');
subplot(4, 4, 2), imshow(edges_sobel_original), title('Sobel - Original');
subplot(4, 4, 3), imshow(edges_prewitt_original), title('Prewitt - Original');
subplot(4, 4, 4), imshow(edges_roberts_original), title('Roberts - Original');
subplot(4, 4, 5), imshow(edges_canny_original), title('Canny - Original');

% Gaussian noise results
subplot(4, 4, 6), imshow(img_gaussian), title('Gaussian Noise');
subplot(4, 4, 7), imshow(edges_sobel_gaussian), title('Sobel - Gaussian');
subplot(4, 4, 8), imshow(edges_prewitt_gaussian), title('Prewitt - Gaussian');
subplot(4, 4, 9), imshow(edges_roberts_gaussian), title('Roberts - Gaussian');
subplot(4, 4, 10), imshow(edges_canny_gaussian), title('Canny - Gaussian');

% Salt & Pepper noise results
subplot(4, 4, 11), imshow(img_salt_pepper), title('Salt & Pepper Noise');
subplot(4, 4, 12), imshow(edges_sobel_sp), title('Sobel - SP');
subplot(4, 4, 13), imshow(edges_prewitt_sp), title('Prewitt - SP');
subplot(4, 4, 14), imshow(edges_roberts_sp), title('Roberts - SP');
subplot(4, 4, 15), imshow(edges_canny_sp), title('Canny - SP');

sgtitle('Edge Detection Comparison Under Different Noise Conditions');
img = imread('C:\Users\Poorvaja\OneDrive\Desktop\DIPimage.jpg');  % Load your image
img_gray = rgb2gray(img);         % Convert to grayscale if necessary
img_gray = double(img_gray);      % Convert to double for processing
% Compute the 2D FFT
fft_img = fft2(img_gray);
fft_shifted = fftshift(fft_img);  % Shift zero frequency component to center

% Compute the magnitude spectrum
magnitude_spectrum = log(1 + abs(fft_shifted));  % Log scale for better visualization

% Display the magnitude spectrum
figure;
imshow(magnitude_spectrum, []);
title('Magnitude Spectrum');
[rows, cols] = size(img_gray);
crow = round(rows/2);
ccol = round(cols/2);

% Create a meshgrid for filter design
[x, y] = meshgrid(1:cols, 1:rows);
center = [crow, ccol];
low_pass_filter = exp(-((x - center(2)).^2 + (y - center(1)).^2) / (2 * (15^2)));
high_pass_filter = 1 - low_pass_filter;  % High-pass filter is the inverse
% Apply low-pass filter
filtered_low_pass = fft_shifted .* low_pass_filter;

% Apply high-pass filter
filtered_high_pass = fft_shifted .* high_pass_filter;

% Compute the inverse FFT to get the filtered images
img_low_pass = ifft2(ifftshift(filtered_low_pass));
img_high_pass = ifft2(ifftshift(filtered_high_pass));
figure;

subplot(2, 2, 1), imshow(img_gray, []), title('Original Image');
subplot(2, 2, 2), imshow(magnitude_spectrum, []), title('Magnitude Spectrum');
subplot(2, 2, 3), imshow(real(img_low_pass), []), title('Low-Pass Filtered Image');
subplot(2, 2, 4), imshow(real(img_high_pass), []), title('High-Pass Filtered Image');

sgtitle('Frequency Domain Image Processing');
% Load images
img1 = imread('C:\Users\Poorvaja\Downloads\smiling face.jpeg');  % Load first image
img2 = imread('C:\Users\Poorvaja\Downloads\frowning face.jpeg');  % Load second image

% Convert to grayscale if necessary
img1_gray = rgb2gray(img1);
img2_gray = rgb2gray(img2);

% Resize the second image to match the first if needed
if ~isequal(size(img1_gray), size(img2_gray))
    img2_gray = imresize(img2_gray, size(img1_gray));
end
% Define the cutoff frequency
cutoff_frequency = 15;

% Get the size of the images
[rows, cols] = size(img1_gray);
crow = round(rows / 2);
ccol = round(cols / 2);

% Create meshgrid for filter design
[x, y] = meshgrid(1:cols, 1:rows);

% Create low-pass filter
low_pass_filter = exp(-((x - ccol).^2 + (y - crow).^2) / (2 * (cutoff_frequency^2)));

% Create high-pass filter
high_pass_filter = 1 - low_pass_filter;  % High-pass filter is the inverse
% FFT of both images
fft_img1 = fft2(double(img1_gray));
fft_img2 = fft2(double(img2_gray));

% Shift the zero frequency component to the center
fft_shifted1 = fftshift(fft_img1);
fft_shifted2 = fftshift(fft_img2);

% Extract low-frequency components from img1 and high-frequency components from img2
low_freq_img1 = fft_shifted1 .* low_pass_filter;  % Low-frequency part of img1
high_freq_img2 = fft_shifted2 .* high_pass_filter; % High-frequency part of img2

% Combine the components
hybrid_image_freq = low_freq_img1 + high_freq_img2;

% Compute the inverse FFT to get the hybrid image
hybrid_image = ifft2(ifftshift(hybrid_image_freq));
hybrid_image = real(hybrid_image);  % Take the real part
figure;

subplot(1, 3, 1), imshow(img1_gray, []), title('Image 1');
subplot(1, 3, 2), imshow(img2_gray, []), title('Image 2');
subplot(1, 3, 3), imshow(hybrid_image, []), title('Hybrid Image');

sgtitle('Hybrid Image Creation');
img = imread('C:\Users\Poorvaja\Downloads\smiling face.jpeg');  % Load your image
img_gray = rgb2gray(img);              % Convert to grayscale if it's in color
% Define original size
[original_rows, original_cols] = size(img_gray);

% Downsample to 50%
new_rows = round(original_rows / 2);
new_cols = round(original_cols / 2);

% Nearest-neighbor interpolation
img_nn_downsampled = imresize(img_gray, [new_rows, new_cols], 'nearest');
img_nn_upsampled = imresize(img_nn_downsampled, [original_rows, original_cols], 'nearest');

% Bilinear interpolation
img_bilinear_downsampled = imresize(img_gray, [new_rows, new_cols], 'bilinear');
img_bilinear_upsampled = imresize(img_bilinear_downsampled, [original_rows, original_cols], 'bilinear');

% Bicubic interpolation
img_bicubic_downsampled = imresize(img_gray, [new_rows, new_cols], 'bicubic');
img_bicubic_upsampled = imresize(img_bicubic_downsampled, [original_rows, original_cols], 'bicubic');
figure;

% Original image
subplot(2, 3, 1), imshow(img_gray, []), title('Original Image');

% Nearest-neighbor
subplot(2, 3, 2), imshow(img_nn_upsampled, []), title('Nearest-Neighbor Upsampled');

% Bilinear
subplot(2, 3, 3), imshow(img_bilinear_upsampled, []), title('Bilinear Upsampled');

% Bicubic
subplot(2, 3, 4), imshow(img_bicubic_upsampled, []), title('Bicubic Upsampled');

% Downsampled images
subplot(2, 3, 5), imshow(img_nn_downsampled, []), title('Nearest-Neighbor Downsampled');
subplot(2, 3, 6), imshow(img_bilinear_downsampled, []), title('Bilinear Downsampled');

sgtitle('Image Resampling Methods');


