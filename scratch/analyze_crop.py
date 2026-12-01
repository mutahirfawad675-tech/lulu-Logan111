from PIL import Image
import numpy as np

img = Image.open(r"C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795716259510_42e5c505.png")
print("Size:", img.size)

# Convert to grayscale numpy array
arr = np.array(img.convert("L"))
# Find black line (values near 0)
row_min = arr.min(axis=1)
line_rows = [y for y, val in enumerate(row_min) if val < 50]
print("Line rows (dark pixels):", line_rows)

# Let's inspect rows with non-white pixels
non_white_rows = [y for y, val in enumerate(row_min) if val < 200]
print("All non-white row ranges:")
# Group into contiguous ranges
import itertools
for k, g in itertools.groupby(enumerate(non_white_rows), lambda ix: ix[0] - ix[1]):
    group = list(g)
    print(f"Row {group[0][1]} to {group[-1][1]} (height {group[-1][1] - group[0][1] + 1})")
