# raylib Functions

## rshapes

### `SetShapesTexture`

<div class="lang_hdr">

```ruby
Raylib.SetShapesTexture(texture, rec)
```

```c
void SetShapesTexture(Texture2D texture, Rectangle rec);
```

</div>



Set texture and rectangle to be used on shapes drawing


### `GetShapesTexture`

<div class="lang_hdr">

```ruby
Raylib.GetShapesTexture()
```

```c
Texture2D GetShapesTexture();
```

</div>



Get texture that is used for shapes drawing


### `GetShapesTextureRectangle`

<div class="lang_hdr">

```ruby
Raylib.GetShapesTextureRectangle()
```

```c
Rectangle GetShapesTextureRectangle();
```

</div>



Get texture source rectangle that is used for shapes drawing


### `DrawPixel`

<div class="lang_hdr">

```ruby
Raylib.DrawPixel(posX, posY, color)
```

```c
void DrawPixel(int posX, int posY, Color color);
```

</div>



Draw a pixel using geometry [Can be slow, use with care]


### `DrawPixelV`

<div class="lang_hdr">

```ruby
Raylib.DrawPixelV(position, color)
```

```c
void DrawPixelV(Vector2 position, Color color);
```

</div>



Draw a pixel using geometry (Vector version) [Can be slow, use with care]


### `DrawLine`

<div class="lang_hdr">

```ruby
Raylib.DrawLine(startPosX, startPosY, endPosX, endPosY, color)
```

```c
void DrawLine(int startPosX, int startPosY, int endPosX, int endPosY, Color color);
```

</div>



Draw a line


### `DrawLineV`

<div class="lang_hdr">

```ruby
Raylib.DrawLineV(startPos, endPos, color)
```

```c
void DrawLineV(Vector2 startPos, Vector2 endPos, Color color);
```

</div>



Draw a line (using gl lines)


### `DrawLineEx`

<div class="lang_hdr">

```ruby
Raylib.DrawLineEx(startPos, endPos, thick, color)
```

```c
void DrawLineEx(Vector2 startPos, Vector2 endPos, float thick, Color color);
```

</div>



Draw a line (using triangles/quads)


### `DrawLineStrip`

<div class="lang_hdr">

```ruby
Raylib.DrawLineStrip(points, pointCount, color)
```

```c
void DrawLineStrip(const Vector2 * points, int pointCount, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw lines sequence (using gl lines)


### `DrawLineBezier`

<div class="lang_hdr">

```ruby
Raylib.DrawLineBezier(startPos, endPos, thick, color)
```

```c
void DrawLineBezier(Vector2 startPos, Vector2 endPos, float thick, Color color);
```

</div>



Draw line segment cubic-bezier in-out interpolation


### `DrawLineDashed`

<div class="lang_hdr">

```ruby
Raylib.DrawLineDashed(startPos, endPos, dashSize, spaceSize, color)
```

```c
void DrawLineDashed(Vector2 startPos, Vector2 endPos, int dashSize, int spaceSize, Color color);
```

</div>



Draw a dashed line


### `DrawCircle`

<div class="lang_hdr">

```ruby
Raylib.DrawCircle(centerX, centerY, radius, color)
```

```c
void DrawCircle(int centerX, int centerY, float radius, Color color);
```

</div>



Draw a color-filled circle


### `DrawCircleV`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleV(center, radius, color)
```

```c
void DrawCircleV(Vector2 center, float radius, Color color);
```

</div>



Draw a color-filled circle (Vector version)


### `DrawCircleGradient`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleGradient(center, radius, inner, outer)
```

```c
void DrawCircleGradient(Vector2 center, float radius, Color inner, Color outer);
```

</div>



Draw a gradient-filled circle


### `DrawCircleSector`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleSector(center, radius, startAngle, endAngle, segments, color)
```

```c
void DrawCircleSector(Vector2 center, float radius, float startAngle, float endAngle, int segments, Color color);
```

</div>



Draw a piece of a circle


### `DrawCircleSectorLines`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleSectorLines(center, radius, startAngle, endAngle, segments, color)
```

```c
void DrawCircleSectorLines(Vector2 center, float radius, float startAngle, float endAngle, int segments, Color color);
```

</div>



Draw circle sector outline


### `DrawCircleSectorLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleSectorLinesEx(center, radius, startAngle, endAngle, segments, thick, color)
```

```c
void DrawCircleSectorLinesEx(Vector2 center, float radius, float startAngle, float endAngle, int segments, float thick, Color color);
```

</div>



Draw circle sector outline with thickness


### `DrawCircleLines`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleLines(centerX, centerY, radius, color)
```

```c
void DrawCircleLines(int centerX, int centerY, float radius, Color color);
```

</div>



Draw circle outline


### `DrawCircleLinesV`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleLinesV(center, radius, color)
```

```c
void DrawCircleLinesV(Vector2 center, float radius, Color color);
```

</div>



Draw circle outline (Vector version)


### `DrawCircleLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawCircleLinesEx(center, radius, thick, color)
```

```c
void DrawCircleLinesEx(Vector2 center, float radius, float thick, Color color);
```

</div>



Draw circle outline with line thickness


### `DrawEllipse`

<div class="lang_hdr">

```ruby
Raylib.DrawEllipse(centerX, centerY, radiusH, radiusV, color)
```

```c
void DrawEllipse(int centerX, int centerY, float radiusH, float radiusV, Color color);
```

</div>



Draw ellipse


### `DrawEllipseV`

<div class="lang_hdr">

```ruby
Raylib.DrawEllipseV(center, radiusH, radiusV, color)
```

```c
void DrawEllipseV(Vector2 center, float radiusH, float radiusV, Color color);
```

</div>



Draw ellipse (Vector version)


### `DrawEllipseLines`

<div class="lang_hdr">

```ruby
Raylib.DrawEllipseLines(centerX, centerY, radiusH, radiusV, color)
```

```c
void DrawEllipseLines(int centerX, int centerY, float radiusH, float radiusV, Color color);
```

</div>



Draw ellipse outline


### `DrawEllipseLinesV`

<div class="lang_hdr">

```ruby
Raylib.DrawEllipseLinesV(center, radiusH, radiusV, color)
```

```c
void DrawEllipseLinesV(Vector2 center, float radiusH, float radiusV, Color color);
```

</div>



Draw ellipse outline (Vector version)


### `DrawEllipseLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawEllipseLinesEx(center, radiusH, radiusV, thick, color)
```

```c
void DrawEllipseLinesEx(Vector2 center, float radiusH, float radiusV, float thick, Color color);
```

</div>



Draw ellipse outline with line thickness


### `DrawRing`

<div class="lang_hdr">

```ruby
Raylib.DrawRing(center, innerRadius, outerRadius, startAngle, endAngle, segments, color)
```

```c
void DrawRing(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, Color color);
```

</div>



Draw ring


### `DrawRingLines`

<div class="lang_hdr">

```ruby
Raylib.DrawRingLines(center, innerRadius, outerRadius, startAngle, endAngle, segments, color)
```

```c
void DrawRingLines(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, Color color);
```

</div>



Draw ring outline


### `DrawRingLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawRingLinesEx(center, innerRadius, outerRadius, startAngle, endAngle, segments, thick, color)
```

```c
void DrawRingLinesEx(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, float thick, Color color);
```

</div>



Draw ring outline with line thickness


### `DrawRectangle`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangle(posX, posY, width, height, color)
```

```c
void DrawRectangle(int posX, int posY, int width, int height, Color color);
```

</div>



Draw a color-filled rectangle


### `DrawRectangleV`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleV(position, size, color)
```

```c
void DrawRectangleV(Vector2 position, Vector2 size, Color color);
```

</div>



Draw a color-filled rectangle (Vector version)


### `DrawRectangleRec`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleRec(rec, color)
```

```c
void DrawRectangleRec(Rectangle rec, Color color);
```

</div>



Draw a color-filled rectangle


### `DrawRectanglePro`

<div class="lang_hdr">

```ruby
Raylib.DrawRectanglePro(rec, origin, rotation, color)
```

```c
void DrawRectanglePro(Rectangle rec, Vector2 origin, float rotation, Color color);
```

</div>



Draw a color-filled rectangle with pro parameters


### `DrawRectangleGradientV`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleGradientV(posX, posY, width, height, top, bottom)
```

```c
void DrawRectangleGradientV(int posX, int posY, int width, int height, Color top, Color bottom);
```

</div>



Draw a vertical-gradient-filled rectangle


### `DrawRectangleGradientH`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleGradientH(posX, posY, width, height, left, right)
```

```c
void DrawRectangleGradientH(int posX, int posY, int width, int height, Color left, Color right);
```

</div>



Draw a horizontal-gradient-filled rectangle


### `DrawRectangleGradientEx`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleGradientEx(rec, col1, col2, col3, col4)
```

```c
void DrawRectangleGradientEx(Rectangle rec, Color col1, Color col2, Color col3, Color col4);
```

</div>



Draw a gradient-filled rectangle with custom vertex colors, counter-clockwise color order


### `DrawRectangleLines`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleLines(posX, posY, width, height, color)
```

```c
void DrawRectangleLines(int posX, int posY, int width, int height, Color color);
```

</div>



Draw rectangle outline


### `DrawRectangleLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleLinesEx(rec, thick, color)
```

```c
void DrawRectangleLinesEx(Rectangle rec, float thick, Color color);
```

</div>



Draw rectangle outline with line thickness


### `DrawRectangleRounded`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleRounded(rec, roundness, segments, color)
```

```c
void DrawRectangleRounded(Rectangle rec, float roundness, int segments, Color color);
```

</div>



Draw rectangle with rounded edges


### `DrawRectangleRoundedLines`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleRoundedLines(rec, roundness, segments, color)
```

```c
void DrawRectangleRoundedLines(Rectangle rec, float roundness, int segments, Color color);
```

</div>



Draw rectangle lines with rounded edges


### `DrawRectangleRoundedLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawRectangleRoundedLinesEx(rec, roundness, segments, thick, color)
```

```c
void DrawRectangleRoundedLinesEx(Rectangle rec, float roundness, int segments, float thick, Color color);
```

</div>



Draw rectangle lines with rounded edges outline and line thickness


### `DrawTriangle`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangle(v1, v2, v3, color)
```

```c
void DrawTriangle(Vector2 v1, Vector2 v2, Vector2 v3, Color color);
```

</div>



Draw a color-filled triangle, counter-clockwise vertex order


### `DrawTriangleLines`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangleLines(v1, v2, v3, color)
```

```c
void DrawTriangleLines(Vector2 v1, Vector2 v2, Vector2 v3, Color color);
```

</div>



Draw triangle outline, counter-clockwise vertex order


### `DrawTriangleLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangleLinesEx(v1, v2, v3, thick, color)
```

```c
void DrawTriangleLinesEx(Vector2 v1, Vector2 v2, Vector2 v3, float thick, Color color);
```

</div>



Draw triangle outline with line thickness, counter-clockwise vertex order


### `DrawTriangleFan`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangleFan(points, pointCount, color)
```

```c
void DrawTriangleFan(const Vector2 * points, int pointCount, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw a triangle fan defined by points (first vertex is the center)


### `DrawTriangleStrip`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangleStrip(points, pointCount, color)
```

```c
void DrawTriangleStrip(const Vector2 * points, int pointCount, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw a triangle strip defined by points


### `DrawTriangleGradient`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangleGradient(v1, v2, v3, c1, c2, c3)
```

```c
void DrawTriangleGradient(Vector2 v1, Vector2 v2, Vector2 v3, Color c1, Color c2, Color c3);
```

</div>



Draw triangle with interpolated colors, counter-clockwise vertex/color order


### `DrawPoly`

<div class="lang_hdr">

```ruby
Raylib.DrawPoly(center, sides, radius, rotation, color)
```

```c
void DrawPoly(Vector2 center, int sides, float radius, float rotation, Color color);
```

</div>



Draw a polygon of n sides


### `DrawPolyLines`

<div class="lang_hdr">

```ruby
Raylib.DrawPolyLines(center, sides, radius, rotation, color)
```

```c
void DrawPolyLines(Vector2 center, int sides, float radius, float rotation, Color color);
```

</div>



Draw a polygon outline of n sides


### `DrawPolyLinesEx`

<div class="lang_hdr">

```ruby
Raylib.DrawPolyLinesEx(center, sides, radius, rotation, thick, color)
```

```c
void DrawPolyLinesEx(Vector2 center, int sides, float radius, float rotation, float thick, Color color);
```

</div>



Draw a polygon outline of n sides with line thickness


### `DrawSplineLinear`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineLinear(points, pointCount, thick, color)
```

```c
void DrawSplineLinear(const Vector2 * points, int pointCount, float thick, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw spline: Linear, minimum 2 points


### `DrawSplineBasis`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineBasis(points, pointCount, thick, color)
```

```c
void DrawSplineBasis(const Vector2 * points, int pointCount, float thick, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw spline: B-Spline, minimum 4 points


### `DrawSplineCatmullRom`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineCatmullRom(points, pointCount, thick, color)
```

```c
void DrawSplineCatmullRom(const Vector2 * points, int pointCount, float thick, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw spline: Catmull-Rom, minimum 4 points


### `DrawSplineBezierQuadratic`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineBezierQuadratic(points, pointCount, thick, color)
```

```c
void DrawSplineBezierQuadratic(const Vector2 * points, int pointCount, float thick, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw spline: Quadratic Bezier, minimum 3 points (1 control point): [p1, c2, p3, c4...]


### `DrawSplineBezierCubic`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineBezierCubic(points, pointCount, thick, color)
```

```c
void DrawSplineBezierCubic(const Vector2 * points, int pointCount, float thick, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw spline: Cubic Bezier, minimum 4 points (2 control points): [p1, c2, c3, p4, c5, c6...]


### `DrawSplineSegmentLinear`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineSegmentLinear(p1, p2, thick, color)
```

```c
void DrawSplineSegmentLinear(Vector2 p1, Vector2 p2, float thick, Color color);
```

</div>



Draw spline segment: Linear, 2 points


### `DrawSplineSegmentBasis`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineSegmentBasis(p1, p2, p3, p4, thick, color)
```

```c
void DrawSplineSegmentBasis(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float thick, Color color);
```

</div>



Draw spline segment: B-Spline, 4 points


### `DrawSplineSegmentCatmullRom`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineSegmentCatmullRom(p1, p2, p3, p4, thick, color)
```

```c
void DrawSplineSegmentCatmullRom(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float thick, Color color);
```

</div>



Draw spline segment: Catmull-Rom, 4 points


### `DrawSplineSegmentBezierQuadratic`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineSegmentBezierQuadratic(p1, c2, p3, thick, color)
```

```c
void DrawSplineSegmentBezierQuadratic(Vector2 p1, Vector2 c2, Vector2 p3, float thick, Color color);
```

</div>



Draw spline segment: Quadratic Bezier, 2 points, 1 control point


### `DrawSplineSegmentBezierCubic`

<div class="lang_hdr">

```ruby
Raylib.DrawSplineSegmentBezierCubic(p1, c2, c3, p4, thick, color)
```

```c
void DrawSplineSegmentBezierCubic(Vector2 p1, Vector2 c2, Vector2 c3, Vector2 p4, float thick, Color color);
```

</div>



Draw spline segment: Cubic Bezier, 2 points, 2 control points


### `GetSplinePointLinear`

<div class="lang_hdr">

```ruby
Raylib.GetSplinePointLinear(startPos, endPos, t)
```

```c
Vector2 GetSplinePointLinear(Vector2 startPos, Vector2 endPos, float t);
```

</div>



Get (evaluate) spline point: Linear


### `GetSplinePointBasis`

<div class="lang_hdr">

```ruby
Raylib.GetSplinePointBasis(p1, p2, p3, p4, t)
```

```c
Vector2 GetSplinePointBasis(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float t);
```

</div>



Get (evaluate) spline point: B-Spline


### `GetSplinePointCatmullRom`

<div class="lang_hdr">

```ruby
Raylib.GetSplinePointCatmullRom(p1, p2, p3, p4, t)
```

```c
Vector2 GetSplinePointCatmullRom(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float t);
```

</div>



Get (evaluate) spline point: Catmull-Rom


### `GetSplinePointBezierQuadratic`

<div class="lang_hdr">

```ruby
Raylib.GetSplinePointBezierQuadratic(p1, c2, p3, t)
```

```c
Vector2 GetSplinePointBezierQuadratic(Vector2 p1, Vector2 c2, Vector2 p3, float t);
```

</div>



Get (evaluate) spline point: Quadratic Bezier


### `GetSplinePointBezierCubic`

<div class="lang_hdr">

```ruby
Raylib.GetSplinePointBezierCubic(p1, c2, c3, p4, t)
```

```c
Vector2 GetSplinePointBezierCubic(Vector2 p1, Vector2 c2, Vector2 c3, Vector2 p4, float t);
```

</div>



Get (evaluate) spline point: Cubic Bezier


### `CheckCollisionRecs`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionRecs(rec1, rec2)
```

```c
bool CheckCollisionRecs(Rectangle rec1, Rectangle rec2);
```

</div>



Check collision between two rectangles


### `CheckCollisionCircles`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionCircles(center1, radius1, center2, radius2)
```

```c
bool CheckCollisionCircles(Vector2 center1, float radius1, Vector2 center2, float radius2);
```

</div>



Check collision between two circles


### `CheckCollisionCircleRec`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionCircleRec(center, radius, rec)
```

```c
bool CheckCollisionCircleRec(Vector2 center, float radius, Rectangle rec);
```

</div>



Check collision between circle and rectangle


### `CheckCollisionCircleLine`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionCircleLine(center, radius, p1, p2)
```

```c
bool CheckCollisionCircleLine(Vector2 center, float radius, Vector2 p1, Vector2 p2);
```

</div>



Check if circle collides with a line created between two points [p1] and [p2]


### `CheckCollisionPointRec`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionPointRec(point, rec)
```

```c
bool CheckCollisionPointRec(Vector2 point, Rectangle rec);
```

</div>



Check if point is inside rectangle


### `CheckCollisionPointCircle`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionPointCircle(point, center, radius)
```

```c
bool CheckCollisionPointCircle(Vector2 point, Vector2 center, float radius);
```

</div>



Check if point is inside circle


### `CheckCollisionPointTriangle`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionPointTriangle(point, p1, p2, p3)
```

```c
bool CheckCollisionPointTriangle(Vector2 point, Vector2 p1, Vector2 p2, Vector2 p3);
```

</div>



Check if point is inside a triangle


### `CheckCollisionPointLine`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionPointLine(point, p1, p2, threshold)
```

```c
bool CheckCollisionPointLine(Vector2 point, Vector2 p1, Vector2 p2, int threshold);
```

</div>



Check if point belongs to line created between two points [p1] and [p2] with defined margin in pixels [threshold]


### `CheckCollisionPointPoly`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionPointPoly(point, points, pointCount)
```

```c
bool CheckCollisionPointPoly(Vector2 point, const Vector2 * points, int pointCount);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Check if point is within a polygon described by array of vertices


### `CheckCollisionLines`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionLines(startPos1, endPos1, startPos2, endPos2, collisionPoint)
```

```c
bool CheckCollisionLines(Vector2 startPos1, Vector2 endPos1, Vector2 startPos2, Vector2 endPos2, Vector2 * collisionPoint);
```

</div>



Check the collision between two lines defined by two points each, returns collision point by reference


### `GetCollisionRec`

<div class="lang_hdr">

```ruby
Raylib.GetCollisionRec(rec1, rec2)
```

```c
Rectangle GetCollisionRec(Rectangle rec1, Rectangle rec2);
```

</div>



Get collision rectangle for two rectangles collision

