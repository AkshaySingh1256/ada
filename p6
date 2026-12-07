import cv2
import numpy as np
from matplotlib import pyplot as plt
 
# 1. Read the image and convert BGR to RGB
img = cv2.imread(r"garden_cat.jpg")
img_rgb = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
 
# Apply blurring
blur = cv2.blur(img_rgb, (55, 55))
 
# Plot First Set: Original vs Blur
plt.figure(figsize=(10, 5))
plt.subplot(121), plt.imshow(img_rgb), plt.title("Original"), plt.axis("off")
plt.subplot(122), plt.imshow(blur), plt.title("Blurred"), plt.axis("off")
plt.show()
 
# 2. Resize and Grayscale for Edge Detection
img = cv2.resize(img, (500, 450), interpolation=cv2.INTER_CUBIC)
gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
 
# 3. Apply Edge Gradients (64-bit float to catch negative transitions)
laplacian_64 = cv2.Laplacian(gray, cv2.CV_64F)
sobelx_64 = cv2.Sobel(gray, cv2.CV_64F, 1, 0, ksize=5)
sobely_64 = cv2.Sobel(gray, cv2.CV_64F, 0, 1, ksize=5)
 
abs_sobelx = cv2.convertScaleAbs(sobelx_64)
abs_sobely = cv2.convertScaleAbs(sobely_64)
sobel_combined = cv2.addWeighted(abs_sobelx, 0.5, abs_sobely, 0.5, 0)
laplacian = cv2.convertScaleAbs(laplacian_64)
 
# Plot Second Set: Edge Detections
plt.figure(figsize=(10, 8))
plt.subplot(2, 2, 1), plt.imshow(laplacian, cmap="gray"), plt.title("Laplacian"), plt.axis("off")
plt.subplot(2, 2, 2), plt.imshow(abs_sobelx, cmap="gray"), plt.title("SobelX"), plt.axis("off")
plt.subplot(2, 2, 3), plt.imshow(abs_sobely, cmap="gray"), plt.title("SobelY"), plt.axis("off")
plt.subplot(2, 2, 4), plt.imshow(sobel_combined, cmap="gray"), plt.title("Combined Sobel"), plt.axis("off")
plt.tight_layout()
plt.show()
