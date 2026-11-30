# 08 - Tensors

Simple notes for beginners.

Topics covered:

1. What are Tensors
2. 0D Tensor (Scalar)
3. 1D Tensor (Vector)
4. 2D Tensor (Matrix)
5. ND Tensors
6. Rank, Axes and Shape
7. Example of 1D Tensors
8. Example of 2D Tensors
9. Example of 3D Tensors
10. Example of 4D Tensors
11. Example of 5D Tensors

---

## 1. What are Tensors?

A tensor is a container that holds numbers in an organized way. It is the main data structure used in machine learning and deep learning.

Computers only understand numbers. So tables, text, images, and videos are first converted into numbers, and those numbers are stored in tensors.

You can think of tensors as a ladder:

- A single number is a tensor.
- A list of numbers is a tensor.
- A table of numbers is a tensor.
- A stack of tables is a tensor.
- A stack of stacks is also a tensor, and so on.

Every tensor has three basic properties:

| Property | Meaning |
|---|---|
| Shape | How many numbers there are in each direction |
| Rank | How many directions (axes) the tensor has |
| Data type | The type of numbers inside, such as integer or decimal |

Tensors are used in libraries like NumPy, TensorFlow, and PyTorch. They are fast because the work can run on a GPU.

| Rank | Name | What it looks like | Example |
|---|---|---|---|
| 0 | Scalar | One number | 5 |
| 1 | Vector | A list | [1, 2, 3] |
| 2 | Matrix | A table | [[1, 2], [3, 4]] |
| 3 | 3D tensor | A stack of tables | Sentences as numbers |
| 4 | 4D tensor | A collection of 3D tensors | A batch of images |
| 5 | 5D tensor | A collection of 4D tensors | A batch of videos |

---

## 2. 0D Tensor (Scalar)

A 0D tensor is just one number. It has no direction, so its rank is 0 and its shape is empty: `()`.

```
5
```

Examples: a loss value, a learning rate, a temperature.

Important: a list with one number, like `[5]`, is not a scalar. It is a 1D tensor with shape `(1,)`.

---

## 3. 1D Tensor (Vector)

A 1D tensor is a list of numbers in one line. It has one direction, so its rank is 1. The shape is written as `(n,)`, where n is how many numbers it has.

```
[1, 2, 3]     shape: (3,)
```

Examples: the features of one house, one word written as numbers.

Common confusion: `[1, 2, 3]` has 3 numbers, but it is still a 1D tensor, because there is only one direction. The 3 tells us the length, not the rank.

---

## 4. 2D Tensor (Matrix)

A 2D tensor is a table with rows and columns. It has two directions, so its rank is 2. The shape is `(rows, columns)`.

```
[[1, 2, 3],
 [4, 5, 6]]     shape: (2, 3)    -> 2 rows, 3 columns
```

Examples: a dataset table (rows are samples, columns are features), a black-and-white image.

---

## 5. ND Tensors

Any tensor with three or more directions is called an ND (n-dimensional) tensor. Each new dimension is made by stacking the previous one:

- 3D = a stack of tables
- 4D = a collection of 3D tensors
- 5D = a collection of 4D tensors

| Rank | Usually used for | Typical shape |
|---|---|---|
| 3 | Text (sentences), time series, one color image | (batch, words, numbers per word) or (height, width, colors) |
| 4 | A batch of images | (images, height, width, colors) |
| 5 | A batch of videos | (videos, frames, height, width, colors) |

Important points:

- The first number in the shape is usually the batch size, meaning how many items are processed together.
- We cannot draw more than 3 directions, so for 4D and 5D just think of a collection of 3D blocks.

---

## 6. Rank, Axes and Shape

Take this tensor:

```
[[1, 2, 3],
 [4, 5, 6]]
```

| Term | Meaning | For this tensor |
|---|---|---|
| Rank | Number of axes (directions) | 2 |
| Axis | One direction of the tensor, counted from 0 | Axis 0 = rows, axis 1 = columns |
| Shape | Size of each axis | (2, 3) |
| Size | Total count of numbers: multiply the shape | 2 x 3 = 6 |

More examples:

| Tensor | Shape | Rank | Size |
|---|---|---|---|
| Scalar | () | 0 | 1 |
| Vector | (5,) | 1 | 5 |
| Matrix | (3, 2) | 2 | 6 |
| 3D tensor | (2, 3, 4) | 3 | 24 |

Working along an axis:

- Add the numbers along axis 0 (down the rows): `[5, 7, 9]`
- Add the numbers along axis 1 (across the columns): `[6, 15]`

Important points:

- Rank here only means the number of axes. It is not the same as "matrix rank" from maths class.
- Reshaping changes the shape but not the size. A shape of (6, 4) can become (2, 3, 4) because both have 24 numbers.
- Most beginner errors in ML are shape mismatches, so always print and check the shape.

---

## 7. Example of 1D Tensors

Simple dataset: house details.

| House | Area (sq ft) | Bedrooms | Age (years) |
|---|---|---|---|
| H1 | 1200 | 3 | 10 |
| H2 | 1500 | 4 | 5 |
| H3 | 900 | 2 | 20 |

A 1D tensor appears in two places in this table.

**One row (one house) is a 1D tensor:**

```
[1200, 3, 10]     shape: (3,)
```

It holds the three features of house H1.

**One column (one feature) is a 1D tensor:**

```
[1200, 1500, 900]     shape: (3,)
```

It holds the area of all three houses.

---

## 8. Example of 2D Tensors

Simple dataset: student exam data.

| Student | Hours studied | Attendance (%) | Previous score |
|---|---|---|---|
| S1 | 2 | 80 | 60 |
| S2 | 4 | 90 | 70 |
| S3 | 6 | 85 | 75 |
| S4 | 8 | 95 | 90 |

The whole table is one 2D tensor:

```
[[2, 80, 60],
 [4, 90, 70],
 [6, 85, 75],
 [8, 95, 90]]     shape: (4, 3)    -> 4 students, 3 features
```

How to read it:

- Rows are samples (students), columns are features.
- One row is a 1D tensor: the first student is `[2, 80, 60]`.
- One value is a scalar: the first student's attendance is `80`.

The final scores of the 4 students can be stored as a separate 1D tensor with shape `(4,)`. In ML, the features go in a 2D tensor and the answers go in a 1D tensor.

---

## 9. Example of 3D Tensors (NLP Vectorization)

Computers cannot read words, so text is converted to numbers. This is called vectorization.

Take two sentences: "I love ML" and "ML is fun".

**Step 1: give every word an ID number.**

| Word | I | love | ML | is | fun |
|---|---|---|---|---|---|
| ID | 0 | 1 | 2 | 3 | 4 |

So the sentences become:

```
"I love ML"   ->  [0, 1, 2]
"ML is fun"   ->  [2, 3, 4]
```

**Step 2: turn each word into a list of numbers (called an embedding).** Here each word gets 4 numbers (the values are only for illustration; real models learn them):

| Word | Embedding |
|---|---|
| I | [0.1, 0.3, -0.2, 0.5] |
| love | [0.7, -0.1, 0.4, 0.2] |
| ML | [0.9, 0.8, 0.1, -0.3] |
| is | [0.0, 0.2, 0.1, 0.1] |
| fun | [0.6, 0.5, -0.4, 0.3] |

**Step 3: put both sentences together.** The result is a 3D tensor:

```
[
  [[0.1, 0.3, -0.2, 0.5],      <- I
   [0.7, -0.1, 0.4, 0.2],      <- love
   [0.9, 0.8, 0.1, -0.3]],     <- ML

  [[0.9, 0.8, 0.1, -0.3],      <- ML
   [0.0, 0.2, 0.1, 0.1],       <- is
   [0.6, 0.5, -0.4, 0.3]]      <- fun
]
```

Shape: `(2, 3, 4)`

| Axis | Size | Meaning |
|---|---|---|
| 0 | 2 | Number of sentences |
| 1 | 3 | Number of words in each sentence |
| 2 | 4 | Numbers used for each word |

How to read it:

- `X[0]` is the first sentence (a 2D tensor of shape (3, 4)).
- `X[0][1]` is the word "love" (a 1D tensor of 4 numbers).
- `X[0][1][0]` is the first number of "love", which is `0.7` (a scalar).

Important points:

- If sentences have different lengths, the short ones are filled with a special padding word so that all have the same length.
- Time series data uses the same layout: (batch, time steps, features).

---

## 10. Example of 4D Tensors (Images)

A color image is made of tiny dots called pixels. Each pixel has 3 numbers (red, green, blue), each from 0 to 255. These three colors are called channels.

One color image is a 3D tensor:

```
shape: (height, width, 3)
```

When many images are stacked together in a batch, we get a 4D tensor:

```
shape: (number of images, height, width, 3)
```

Example: 32 color images, each 224 pixels tall and 224 pixels wide:

```
shape: (32, 224, 224, 3)
```

| Axis | Size | Meaning |
|---|---|---|
| 0 | 32 | Number of images (batch) |
| 1 | 224 | Height in pixels |
| 2 | 224 | Width in pixels |
| 3 | 3 | Color channels (red, green, blue) |

Tiny example: 2 images, each 2 x 2 pixels, in color, has shape `(2, 2, 2, 3)`. That is 24 numbers in total (2 x 2 x 2 x 3).

Important points:

- A black-and-white image has only 1 channel, so a batch of them has shape like `(32, 28, 28, 1)`.
- Different libraries use different orders. TensorFlow and Keras use (images, height, width, channels). PyTorch uses (images, channels, height, width). Always check what your library expects.

---

## 11. Example of 5D Tensors (Video)

A video is just many images (called frames) shown one after another.

One video is a 4D tensor:

```
shape: (frames, height, width, 3)
```

A batch of videos is a 5D tensor:

```
shape: (number of videos, frames, height, width, 3)
```

Example: 4 videos, each with 16 frames of 112 x 112 pixels in color:

```
shape: (4, 16, 112, 112, 3)
```

| Axis | Size | Meaning |
|---|---|---|
| 0 | 4 | Number of videos (batch) |
| 1 | 16 | Frames in each video (time) |
| 2 | 112 | Height in pixels |
| 3 | 112 | Width in pixels |
| 4 | 3 | Color channels |

Important points:

- A 5D tensor is a batch of 4D tensors, and each 4D tensor is one video.
- Another 5D example is a batch of 3D medical scans, where depth takes the place of frames.
- Video tensors are very large, so batches are small and videos are often shrunk or sampled to fewer frames.

---

## Summary

| Rank | Name | Shape example | Example from this chapter |
|---|---|---|---|
| 0 | Scalar | () | One number, like 80 |
| 1 | Vector | (3,) | One house: [1200, 3, 10] |
| 2 | Matrix | (4, 3) | The student table |
| 3 | 3D tensor | (2, 3, 4) | Two sentences as numbers |
| 4 | 4D tensor | (32, 224, 224, 3) | A batch of color images |
| 5 | 5D tensor | (4, 16, 112, 112, 3) | A batch of videos |

Key takeaways:

- Rank is the number of axes, shape is the size of each axis, and size is the total count of numbers.
- A higher-rank tensor is a stack of lower-rank tensors.
- The first axis is usually the batch.
- Always check the shape of your tensors.

---

## Further Reading

GeeksforGeeks page (easiest, start here)

- [What is Tensor and Tensor Shapes?](https://www.geeksforgeeks.org/deep-learning/what-is-tensor-and-tensor-shapes/)

Research papers (PDF, more advanced; read only the introduction for now)

- [Array Programming with NumPy](https://arxiv.org/pdf/2006.10256) (Harris et al., 2020): explains arrays (tensors), shape, and axes.
- [PyTorch: An Imperative Style, High-Performance Deep Learning Library](https://arxiv.org/pdf/1912.01703) (Paszke et al., 2019): why deep learning libraries are built around tensors.