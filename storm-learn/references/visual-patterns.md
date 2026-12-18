# Visual pattern picker (concept type -> picture)

| Concept type | Best visual | Example (optimization) |
|---|---|---|
| Function behavior | Line/contour plot with the point marked | Loss curve; contour map of a 2-D bowl |
| Iterative process | Step-by-step path on the plot + table of values | Gradient descent zig-zagging down a contour map |
| Parameter effect | Slider that re-draws the plot | Learning rate: too small crawls, too large diverges |
| Structure / hierarchy | Tree or dependency graph | Map: unconstrained -> constrained -> convex -> non-convex |
| Comparison | Small table with 3-4 rows, icons for pros/cons | SGD vs Adam vs Newton |
| Cause and flow | Flowchart or sequence diagram | Training loop: forward -> loss -> gradient -> update |
| Geometry of math | Annotated diagram | Gradient perpendicular to contour; Lagrange multipliers as touching curves |
| Common mistake | "Wrong vs right" side-by-side | Local minimum vs global minimum |
| Numbers | Worked table, one row per iteration | x0=3, lr=0.1: 3 -> 2.4 -> 1.92 ... |

## Rules
- One idea per picture; label axes and key points directly on the figure.
- Pair every plot with a 1-line caption saying what to notice.
- Prefer inline SVG + small vanilla JS for sliders (no external libraries, works offline).
- Color encodes nothing alone: add shapes or labels. Check contrast in light and dark.
- If a picture needs a paragraph to decode, simplify the picture.
