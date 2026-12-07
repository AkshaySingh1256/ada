import cv2
import time
from google.colab.patches import cv2_imshow
 
# Load video (or GIF)
cap = cv2.VideoCapture('garden_cat_video.avi')
 
if not cap.isOpened():
    print("Error opening video file.")
else:
    print("Video loaded successfully!")
 
while True:
    ret, frame = cap.read()
    if not ret:
        print("End of video reached.")
        break
    cv2_imshow(frame)
    time.sleep(0.1)
 
cap.release()
cv2.destroyAllWindows()
Output:
 
2) Flipping and Writing Video Frames — Code:
import cv2
from google.colab.patches import cv2_imshow
 
capture = cv2.VideoCapture('garden_cat_video.avi')
 
if not capture.isOpened():
    print("Error opening video file.")
else:
    frame_width = int(capture.get(cv2.CAP_PROP_FRAME_WIDTH))
    frame_height = int(capture.get(cv2.CAP_PROP_FRAME_HEIGHT))
    fps = capture.get(cv2.CAP_PROP_FPS)
    print(f"Image frame width: {frame_width}")
    print(f"Image frame height: {frame_height}")
    print(f"Frame rate: {fps:.2f}")
 
    fourcc = cv2.VideoWriter_fourcc(*'XVID')
    out = cv2.VideoWriter('/content/output.mp4', fourcc, 20.0, (frame_width, frame_height))
 
    while True:
        ret, frame = capture.read()
        if not ret:
            print("End of video reached.")
            break
        flipped_frame = cv2.flip(frame, 0)
        out.write(flipped_frame)
 
    capture.release()
    out.release()
    cv2_imshow(flipped_frame)
    print("Video processing complete. Output saved as 'output.mp4'.")
Output:
 

 
