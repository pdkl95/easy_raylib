#include "easy_raylib.h"

static VALUE erl_SetShapesTexture(VALUE self, VALUE texture, VALUE source)
{
    Texture2D *tex = VALUE2Texture2D(texture);
    Rectangle *rec = VALUE2Rectangle(source);
    SetShapesTexture(*tex, *rec);
    return Qnil;
}

static VALUE erl_GetShapesTexture(VALUE self)
{
    Texture2D tex = GetShapesTexture();
    return Texture2D2VALUE(tex);
}

static VALUE erl_GetShapesTextureRectangle(VALUE self)
{
    Rectangle rec = GetShapesTextureRectangle();
    return Rectangle2VALUE(rec);
}

/****************
 * Basic shapes *
 ****************/

/* Pixel */

static VALUE erl_DrawPixel(VALUE self, VALUE posX, VALUE posY, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawPixel((float)NUM2DBL(posX), (float)NUM2DBL(posY), *ccolor);
    return Qnil;
}

static VALUE erl_DrawPixelV(VALUE self, VALUE position, VALUE color)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Color *ccolor = VALUE2Color(color);
    DrawPixelV(*vposition, *ccolor);
    return Qnil;
}

/* Line */

static VALUE erl_DrawLine(VALUE self, VALUE startPosX, VALUE startPosY, VALUE endPosX, VALUE endPosY, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawLine(NUM2INT(startPosX),
             NUM2INT(startPosY),
             NUM2INT(endPosX),
             NUM2INT(endPosY),
             *ccolor);
    return Qnil;
}

static VALUE erl_DrawLineV(VALUE self, VALUE startPos, VALUE endPos, VALUE color)
{
    Vector2 *vstartPos = VALUE2Vector2(startPos);
    Vector2 *vendPos   = VALUE2Vector2(endPos);
    Color *ccolor = VALUE2Color(color);
    DrawLineV(*vstartPos,
              *vendPos,
              *ccolor);
    return Qnil;
}

static VALUE erl_DrawLineEx(VALUE self, VALUE startPos, VALUE endPos, VALUE thick, VALUE color)
{
    Vector2 *vstartPos = VALUE2Vector2(startPos);
    Vector2 *vendPos   = VALUE2Vector2(endPos);
    Color *ccolor = VALUE2Color(color);
    DrawLineEx(*vstartPos,
               *vendPos,
               (float)NUM2DBL(thick),
               *ccolor);
    return Qnil;
}

static VALUE erl_DrawLineStrip(VALUE self, VALUE points, VALUE pointCount, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawLineStrip(pbuf, required_pointCount, *ccolor);
    return Qnil;
}

static VALUE erl_DrawLineBezier(VALUE self, VALUE startPos, VALUE endPos, VALUE thick, VALUE color)
{
    Vector2 *vstartPos = VALUE2Vector2(startPos);
    Vector2 *vendPos   = VALUE2Vector2(endPos);
    Color *ccolor = VALUE2Color(color);
    DrawLineBezier(*vstartPos,
                   *vendPos,
                   (float)NUM2DBL(thick),
                   *ccolor);
    return Qnil;
}

static VALUE erl_DrawLineDashed(VALUE self, VALUE startPos, VALUE endPos, VALUE dashSize, VALUE spaceSize, VALUE color)
{
    Vector2 *vstartPos = VALUE2Vector2(startPos);
    Vector2 *vendPos   = VALUE2Vector2(endPos);
    Color *ccolor = VALUE2Color(color);
    DrawLineDashed(*vstartPos,
                   *vendPos,
                   NUM2INT(dashSize),
                   NUM2INT(spaceSize),
                   *ccolor);
    return Qnil;
}

/* Circle */

static VALUE erl_DrawCircle(VALUE self, VALUE centerX, VALUE centerY, VALUE radius, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawCircle(NUM2INT(centerX),
               NUM2INT(centerY),
               (float)NUM2DBL(radius),
               *ccolor);
    return Qnil;
}

static VALUE erl_DrawCircleV(VALUE self, VALUE center, VALUE radius, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawCircleV(*vcenter, (float)NUM2DBL(radius), *ccolor);
    return Qnil;
}

static VALUE erl_DrawCircleGradient(VALUE self, VALUE center, VALUE radius, VALUE inner, VALUE outer)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *cinner = VALUE2Color(inner);
    Color *couter = VALUE2Color(outer);
    DrawCircleGradient(*vcenter, (float)NUM2DBL(radius), *cinner, *couter);
    return Qnil;
}

static VALUE erl_DrawCircleSector(VALUE self, VALUE center, VALUE radius, VALUE startAngle, VALUE endAngle, VALUE segments, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawCircleSector(*vcenter,
                     (float)NUM2DBL(radius),
                     (float)NUM2DBL(startAngle),
                     (float)NUM2DBL(endAngle),
                     NUM2INT(segments),
                     *ccolor);
    return Qnil;
}

static VALUE erl_DrawCircleSectorLines(VALUE self, VALUE center, VALUE radius, VALUE startAngle, VALUE endAngle, VALUE segments, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawCircleSectorLines(*vcenter,
                          (float)NUM2DBL(radius),
                          (float)NUM2DBL(startAngle),
                          (float)NUM2DBL(endAngle),
                          NUM2INT(segments),
                          *ccolor);
    return Qnil;
}

static VALUE erl_DrawCircleSectorLinesEx(VALUE self, VALUE center, VALUE radius, VALUE startAngle, VALUE endAngle, VALUE segments, VALUE thick, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawCircleSectorLinesEx(*vcenter,
                            (float)NUM2DBL(radius),
                            (float)NUM2DBL(startAngle),
                            (float)NUM2DBL(endAngle),
                            NUM2INT(segments),
                            (float)NUM2DBL(thick),
                            *ccolor);
    return Qnil;
}

static VALUE erl_DrawCircleLines(VALUE self, VALUE centerX, VALUE centerY, VALUE radius, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawCircleLines(NUM2INT(centerX),
                    NUM2INT(centerY),
                    (float)NUM2DBL(radius),
                    *ccolor);
    return Qnil;
}

static VALUE erl_DrawCircleLinesV(VALUE self, VALUE center, VALUE radius, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawCircleLinesV(*vcenter, (float)NUM2DBL(radius), *ccolor);
    return Qnil;
}

static VALUE erl_DrawCircleLinesEx(VALUE self, VALUE center, VALUE radius, VALUE thick, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawCircleLinesEx(*vcenter, (float)NUM2DBL(radius), (float)NUM2DBL(thick), *ccolor);
    return Qnil;
}

/* Ellipse */

static VALUE erl_DrawEllipse(VALUE self, VALUE centerX, VALUE centerY, VALUE radiusH, VALUE radiusV, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawEllipse(NUM2INT(centerX),
                NUM2INT(centerY),
                (float)NUM2DBL(radiusH),
                (float)NUM2DBL(radiusV),
                *ccolor);
    return Qnil;
}

static VALUE erl_DrawEllipseV(VALUE self, VALUE center, VALUE radiusH, VALUE radiusV, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawEllipseV(*vcenter,
                 (float)NUM2DBL(radiusH),
                 (float)NUM2DBL(radiusV),
                 *ccolor);
    return Qnil;
}

static VALUE erl_DrawEllipseLines(VALUE self, VALUE centerX, VALUE centerY, VALUE radiusH, VALUE radiusV, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawEllipseLines(NUM2INT(centerX),
                     NUM2INT(centerY),
                     (float)NUM2DBL(radiusH),
                     (float)NUM2DBL(radiusV),
                     *ccolor);
    return Qnil;
}

static VALUE erl_DrawEllipseLinesV(VALUE self, VALUE center, VALUE radiusH, VALUE radiusV, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawEllipseLinesV(*vcenter,
                      (float)NUM2DBL(radiusH),
                      (float)NUM2DBL(radiusV),
                      *ccolor);
    return Qnil;
}

static VALUE erl_DrawEllipseLinesEx(VALUE self, VALUE center, VALUE radiusH, VALUE radiusV, VALUE thick, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawEllipseLinesEx(*vcenter,
                       (float)NUM2DBL(radiusH),
                       (float)NUM2DBL(radiusV),
                       (float)NUM2DBL(thick),
                       *ccolor);
    return Qnil;
}

/* Ring */

static VALUE erl_DrawRing(VALUE self, VALUE center, VALUE innerRadius, VALUE outerRadius, VALUE startAngle, VALUE endAngle, VALUE segments, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawRing(*vcenter,
             (float)NUM2DBL(innerRadius),
             (float)NUM2DBL(outerRadius),
             (float)NUM2DBL(startAngle),
             (float)NUM2DBL(endAngle),
             NUM2INT(segments),
             *ccolor);
    return Qnil;
}

static VALUE erl_DrawRingLines(VALUE self, VALUE center, VALUE innerRadius, VALUE outerRadius, VALUE startAngle, VALUE endAngle, VALUE segments, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawRingLines(*vcenter,
                  (float)NUM2DBL(innerRadius),
                  (float)NUM2DBL(outerRadius),
                  (float)NUM2DBL(startAngle),
                  (float)NUM2DBL(endAngle),
                  NUM2INT(segments),
                  *ccolor);
    return Qnil;
}

static VALUE erl_DrawRingLinesEx(VALUE self, VALUE center, VALUE innerRadius, VALUE outerRadius, VALUE startAngle, VALUE endAngle, VALUE segments, VALUE thick, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawRingLinesEx(*vcenter,
                    (float)NUM2DBL(innerRadius),
                    (float)NUM2DBL(outerRadius),
                    (float)NUM2DBL(startAngle),
                    (float)NUM2DBL(endAngle),
                    NUM2INT(segments),
                    (float)NUM2DBL(thick),
                    *ccolor);
    return Qnil;
}

/* Rectangle */

static VALUE erl_DrawRectangle(VALUE self, VALUE posX, VALUE posY, VALUE width, VALUE height, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawRectangle(NUM2DBL(posX),
                  NUM2DBL(posY),
                  NUM2DBL(width),
                  NUM2DBL(height),
                  *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectangleV(VALUE self, VALUE position, VALUE size, VALUE color)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Vector2 *vsize     = VALUE2Vector2(size);
    Color *ccolor = VALUE2Color(color);
    DrawRectangleV(*vposition,
                   *vsize,
                   *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectangleRec(VALUE self, VALUE rec, VALUE color)
{
    Rectangle *vrec = VALUE2Rectangle(rec);
    Color *ccolor   = VALUE2Color(color);
    DrawRectangleRec(*vrec,
                     *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectanglePro(VALUE self, VALUE rec, VALUE origin, VALUE rotation, VALUE color)
{
    Rectangle *vrec  = VALUE2Rectangle(rec);
    Vector2 *vorigin = VALUE2Vector2(origin);
    Color *ccolor = VALUE2Color(color);
    DrawRectanglePro(*vrec,
                     *vorigin,
                     (float)NUM2DBL(rotation),
                     *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectangleGradientH(VALUE self, VALUE posX, VALUE posY, VALUE width, VALUE height, VALUE left, VALUE right)
{
    Color *cleft  = VALUE2Color(left);
    Color *cright = VALUE2Color(right);
    DrawRectangleGradientV(NUM2DBL(posX),
                           NUM2DBL(posY),
                           NUM2DBL(width),
                           NUM2DBL(height),
                           *cleft,
                           *cright);
    return Qnil;
}

static VALUE erl_DrawRectangleGradientV(VALUE self, VALUE posX, VALUE posY, VALUE width, VALUE height, VALUE top, VALUE bottom)
{
    Color *ctop    = VALUE2Color(top);
    Color *cbottom = VALUE2Color(bottom);
    DrawRectangleGradientV(NUM2DBL(posX),
                           NUM2DBL(posY),
                           NUM2DBL(width),
                           NUM2DBL(height),
                           *ctop,
                           *cbottom);
    return Qnil;
}

static VALUE erl_DrawRectangleGradientEx(VALUE self, VALUE rec, VALUE topLeft, VALUE bottomLeft, VALUE bottomRight, VALUE topRight)
{
    Rectangle *vrec = VALUE2Rectangle(rec);
    Color *ctopLeft     = VALUE2Color(topLeft);
    Color *cbottomLeft  = VALUE2Color(bottomLeft);
    Color *cbottomRight = VALUE2Color(bottomRight);
    Color *ctopRight    = VALUE2Color(topRight);
    DrawRectangleGradientEx(*vrec,
                            *ctopLeft,
                            *cbottomLeft,
                            *cbottomRight,
                            *ctopRight);
    return Qnil;
}

static VALUE erl_DrawRectangleLines(VALUE self, VALUE posX, VALUE posY, VALUE width, VALUE height, VALUE color)
{
    Color *ccolor = VALUE2Color(color);
    DrawRectangleLines(NUM2INT(posX),
                       NUM2INT(posY),
                       NUM2INT(width),
                       NUM2INT(height),
                       *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectangleLinesEx(VALUE self, VALUE rec, VALUE lineThick, VALUE color)
{
    Rectangle *vrec = VALUE2Rectangle(rec);
    Color *ccolor = VALUE2Color(color);
    DrawRectangleLinesEx(*vrec,
                         (float)NUM2DBL(lineThick),
                         *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectangleRounded(VALUE self, VALUE rec, VALUE roundness, VALUE segments, VALUE color)
{
    Rectangle *vrec = VALUE2Rectangle(rec);
    Color *ccolor   = VALUE2Color(color);
    DrawRectangleRounded(*vrec,
                         (float)NUM2DBL(roundness),
                         NUM2INT(segments),
                         *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectangleRoundedLines(VALUE self, VALUE rec, VALUE roundness, VALUE segments, VALUE color)
{
    Rectangle *vrec = VALUE2Rectangle(rec);
    Color *ccolor   = VALUE2Color(color);
    DrawRectangleRoundedLines(*vrec,
                              (float)NUM2DBL(roundness),
                              NUM2INT(segments),
                              *ccolor);
    return Qnil;
}

static VALUE erl_DrawRectangleRoundedLinesEx(VALUE self, VALUE rec, VALUE roundness, VALUE segments, VALUE lineThick, VALUE color)
{
    Rectangle *vrec = VALUE2Rectangle(rec);
    Color *ccolor   = VALUE2Color(color);
    DrawRectangleRoundedLinesEx(*vrec,
                                (float)NUM2DBL(roundness),
                                NUM2INT(segments),
                                (float)NUM2DBL(lineThick),
                                *ccolor);
    return Qnil;
}

/* Triangle */

static VALUE erl_DrawTriangle(VALUE self, VALUE v1, VALUE v2, VALUE v3, VALUE color)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    Vector2 *vv3 = VALUE2Vector2(v3);
    Color *ccolor = VALUE2Color(color);
    DrawTriangle(*vv1,
                 *vv2,
                 *vv3,
                 *ccolor);
    return Qnil;
}

static VALUE erl_DrawTriangleGradient(VALUE self, VALUE v1, VALUE v2, VALUE v3, VALUE c1, VALUE c2, VALUE c3)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    Vector2 *vv3 = VALUE2Vector2(v3);
    Color *cc1 = VALUE2Color(c1);
    Color *cc2 = VALUE2Color(c2);
    Color *cc3 = VALUE2Color(c3);
    DrawTriangleGradient(*vv1, *vv2, *vv3,
                         *cc1, *cc2, *cc3);
    return Qnil;
}

static VALUE erl_DrawTriangleLines(VALUE self, VALUE v1, VALUE v2, VALUE v3, VALUE color)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    Vector2 *vv3 = VALUE2Vector2(v3);
    Color *ccolor = VALUE2Color(color);
    DrawTriangleLines(*vv1,
                      *vv2,
                      *vv3,
                      *ccolor);
    return Qnil;
}

static VALUE erl_DrawTriangleLinesEx(VALUE self, VALUE v1, VALUE v2, VALUE v3, VALUE thick, VALUE color)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    Vector2 *vv3 = VALUE2Vector2(v3);
    Color *ccolor = VALUE2Color(color);
    DrawTriangleLinesEx(*vv1,
                        *vv2,
                        *vv3,
                        (float)NUM2DBL(thick),
                        *ccolor);
    return Qnil;
}

static VALUE erl_DrawTriangleFan(VALUE self, VALUE points, VALUE pointCount, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawTriangleFan(pbuf, required_pointCount, *ccolor);
    return Qnil;
}

static VALUE erl_DrawTriangleStrip(VALUE self, VALUE points, VALUE pointCount, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawTriangleStrip(pbuf, required_pointCount, *ccolor);
    return Qnil;
}

/* Poly */

static VALUE erl_DrawPoly(VALUE self, VALUE center, VALUE sides, VALUE radius, VALUE rotation, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawPoly(*vcenter,
             NUM2INT(sides),
             (float)NUM2DBL(radius),
             (float)NUM2DBL(rotation),
             *ccolor);
    return Qnil;
}


static VALUE erl_DrawPolyLines(VALUE self, VALUE center, VALUE sides, VALUE radius, VALUE rotation, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawPolyLines(*vcenter,
                  NUM2INT(sides),
                  (float)NUM2DBL(radius),
                  (float)NUM2DBL(rotation),
                  *ccolor);
    return Qnil;
}


static VALUE erl_DrawPolyLinesEx(VALUE self, VALUE center, VALUE sides, VALUE radius, VALUE rotation, VALUE lineThick, VALUE color)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Color *ccolor = VALUE2Color(color);
    DrawPolyLinesEx(*vcenter,
                    NUM2INT(sides),
                    (float)NUM2DBL(radius),
                    (float)NUM2DBL(rotation),
                    (float)NUM2DBL(lineThick),
                    *ccolor);
    return Qnil;
}

/***********
 * Splines *
 ***********/

static VALUE erl_DrawSplineLinear(VALUE self, VALUE points, VALUE pointCount, VALUE thick, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawSplineLinear(pbuf, required_pointCount, (float)NUM2DBL(thick), *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineBasis(VALUE self, VALUE points, VALUE pointCount, VALUE thick, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawSplineBasis(pbuf, required_pointCount, (float)NUM2DBL(thick), *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineCatmullRom(VALUE self, VALUE points, VALUE pointCount, VALUE thick, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawSplineCatmullRom(pbuf, required_pointCount, (float)NUM2DBL(thick), *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineBezierQuadratic(VALUE self, VALUE points, VALUE pointCount, VALUE thick, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawSplineBezierQuadratic(pbuf, required_pointCount, (float)NUM2DBL(thick), *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineBezierCubic(VALUE self, VALUE points, VALUE pointCount, VALUE thick, VALUE color)
{
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    Color *ccolor = VALUE2Color(color);
    DrawSplineBezierCubic(pbuf, required_pointCount, (float)NUM2DBL(thick), *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineSegmentLinear(VALUE self, VALUE p1, VALUE p2, VALUE thick, VALUE color)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vp2 = VALUE2Vector2(p2);
    Color *ccolor = VALUE2Color(color);
    DrawSplineSegmentLinear(*vp1, *vp2,
                            (float)NUM2DBL(thick),
                            *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineSegmentBasis(VALUE self, VALUE p1, VALUE p2, VALUE p3, VALUE p4, VALUE thick, VALUE color)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vp2 = VALUE2Vector2(p2);
    Vector2 *vp3 = VALUE2Vector2(p3);
    Vector2 *vp4 = VALUE2Vector2(p4);
    Color *ccolor = VALUE2Color(color);
    DrawSplineSegmentBasis(*vp1, *vp2, *vp3, *vp4,
                           (float)NUM2DBL(thick),
                           *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineSegmentCatmullRom(VALUE self, VALUE p1, VALUE p2, VALUE p3, VALUE p4, VALUE thick, VALUE color)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vp2 = VALUE2Vector2(p2);
    Vector2 *vp3 = VALUE2Vector2(p3);
    Vector2 *vp4 = VALUE2Vector2(p4);
    Color *ccolor = VALUE2Color(color);
    DrawSplineSegmentCatmullRom(*vp1, *vp2, *vp3, *vp4,
                                (float)NUM2DBL(thick),
                                *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineSegmentBezierQuadratic(VALUE self, VALUE p1, VALUE c2, VALUE p3, VALUE thick, VALUE color)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vc2 = VALUE2Vector2(c2);
    Vector2 *vp3 = VALUE2Vector2(p3);
    Color *ccolor = VALUE2Color(color);
    DrawSplineSegmentBezierQuadratic(*vp1, *vc2, *vp3,
                                     (float)NUM2DBL(thick),
                                     *ccolor);
    return Qnil;
}

static VALUE erl_DrawSplineSegmentBezierCubic(VALUE self, VALUE p1, VALUE c2, VALUE c3, VALUE p4, VALUE thick, VALUE color)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vc2 = VALUE2Vector2(c2);
    Vector2 *vc3 = VALUE2Vector2(c3);
    Vector2 *vp4 = VALUE2Vector2(p4);
    Color *ccolor = VALUE2Color(color);
    DrawSplineSegmentBezierCubic(*vp1, *vc2, *vc3, *vp4,
                                 (float)NUM2DBL(thick),
                                 *ccolor);
    return Qnil;
}

/****************************
 * Splines point evaluation *
 ****************************/

static VALUE erl_GetSplinePointLinear(VALUE self, VALUE startPos, VALUE endPos, VALUE t)
{
    Vector2 *vstartPos = VALUE2Vector2(startPos);
    Vector2 *vendPos   = VALUE2Vector2(endPos);
    GetSplinePointLinear(*vstartPos, *vendPos, (float)NUM2DBL(t));
    return Qnil;
}

static VALUE erl_GetSplinePointBasis(VALUE self, VALUE p1, VALUE p2, VALUE p3, VALUE p4, VALUE t)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vp2 = VALUE2Vector2(p2);
    Vector2 *vp3 = VALUE2Vector2(p3);
    Vector2 *vp4 = VALUE2Vector2(p4);
    GetSplinePointBasis(*vp1, *vp2, *vp3, *vp4, (float)NUM2DBL(t));
    return Qnil;
}

static VALUE erl_GetSplinePointCatmullRom(VALUE self, VALUE p1, VALUE p2, VALUE p3, VALUE p4, VALUE t)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vp2 = VALUE2Vector2(p2);
    Vector2 *vp3 = VALUE2Vector2(p3);
    Vector2 *vp4 = VALUE2Vector2(p4);
    GetSplinePointCatmullRom(*vp1, *vp2, *vp3, *vp4, (float)NUM2DBL(t));
    return Qnil;
}

static VALUE erl_GetSplinePointBezierQuadratic(VALUE self, VALUE p1, VALUE c2, VALUE p3, VALUE t)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vc2 = VALUE2Vector2(c2);
    Vector2 *vp3 = VALUE2Vector2(p3);
    GetSplinePointBezierQuadratic(*vp1, *vc2, *vp3, (float)NUM2DBL(t));
    return Qnil;
}

static VALUE erl_GetSplinePointBezierCubic(VALUE self, VALUE p1, VALUE c2, VALUE c3, VALUE p4, VALUE t)
{
    Vector2 *vp1 = VALUE2Vector2(p1);
    Vector2 *vc2 = VALUE2Vector2(c2);
    Vector2 *vc3 = VALUE2Vector2(c3);
    Vector2 *vp4 = VALUE2Vector2(p4);
    GetSplinePointBezierCubic(*vp1, *vc2, *vc3, *vp4, (float)NUM2DBL(t));
    return Qnil;
}

/************************************
 * Basic shapes collision detection *
 ************************************/

static VALUE erl_CheckCollisionRecs(VALUE self, VALUE rec1, VALUE rec2)
{
    Rectangle *rrec1 = VALUE2Rectangle(rec1);
    Rectangle *rrec2 = VALUE2Rectangle(rec2);
    if (CheckCollisionRecs(*rrec1, *rrec2)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_CheckCollisionCircles(VALUE self, VALUE center1, VALUE radius1, VALUE center2, VALUE radius2)
{
    Vector2 *vcenter1 = VALUE2Vector2(center1);
    Vector2 *vcenter2 = VALUE2Vector2(center2);
    if (CheckCollisionCircles(*vcenter1, (float)NUM2DBL(radius1),
                              *vcenter2, (float)NUM2DBL(radius2))
    ) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_CheckCollisionCircleRec(VALUE self, VALUE center, VALUE radius, VALUE rec)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Rectangle *rrec = VALUE2Rectangle(rec);
    if (CheckCollisionCircleRec(*vcenter, (float)NUM2DBL(radius), *rrec)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_CheckCollisionCircleLine(VALUE self, VALUE center, VALUE radius, VALUE p1, VALUE p2)
{
    Vector2 *vcenter = VALUE2Vector2(center);
    Vector2 *vp1     = VALUE2Vector2(p1);
    Vector2 *vp2     = VALUE2Vector2(p2);
    if (CheckCollisionCircleLine(*vcenter, (float)NUM2DBL(radius), *vp1, *vp2)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_CheckCollisionPointRec(VALUE self, VALUE point, VALUE rec)
{
    Vector2 *vpoint = VALUE2Vector2(point);
    Rectangle *rrec = VALUE2Rectangle(rec);
    if (CheckCollisionPointRec(*vpoint, *rrec)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_CheckCollisionPointCircle(VALUE self, VALUE point, VALUE center, VALUE radius)
{
    Vector2 *vpoint  = VALUE2Vector2(point);
    Vector2 *vcenter = VALUE2Vector2(center);
    if (CheckCollisionPointCircle(*vpoint, *vcenter, (float)NUM2DBL(radius))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_CheckCollisionPointTriangle(VALUE self, VALUE point, VALUE p1, VALUE p2, VALUE p3)
{
    Vector2 *vpoint = VALUE2Vector2(point);
    Vector2 *vp1     = VALUE2Vector2(p1);
    Vector2 *vp2     = VALUE2Vector2(p2);
    Vector2 *vp3     = VALUE2Vector2(p3);
    if (CheckCollisionPointTriangle(*vpoint, *vp1, *vp2, *vp3)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_CheckCollisionPointLine(VALUE self, VALUE point, VALUE p1, VALUE p2, VALUE threshold)
{
    Vector2 *vpoint = VALUE2Vector2(point);
    Vector2 *vp1     = VALUE2Vector2(p1);
    Vector2 *vp2     = VALUE2Vector2(p2);
    if (CheckCollisionPointLine(*vpoint, *vp1, *vp2, (float)NUM2DBL(threshold))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_CheckCollisionPointPoly(VALUE self, VALUE point, VALUE points)
{
    int pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &pointCount);
    Vector2 *vpoint = VALUE2Vector2(point);
    if (CheckCollisionPointPoly(*vpoint, pbuf, pointCount)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_CheckCollisionLines(VALUE self, VALUE startPos1, VALUE endPos1, VALUE startPos2, VALUE endPos2, VALUE collisionPoint)
{
    Vector2 *vstartPos1 = VALUE2Vector2(startPos1);
    Vector2   *vendPos1 = VALUE2Vector2(  endPos1);
    Vector2 *vstartPos2 = VALUE2Vector2(startPos2);
    Vector2   *vendPos2 = VALUE2Vector2(  endPos2);
    Vector2 *vcollisionPoint = VALUE2Vector2(collisionPoint);

    if (CheckCollisionLines(*vstartPos1, *vendPos1, *vstartPos2, *vendPos2, vcollisionPoint)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


static VALUE erl_GetCollisionRec(VALUE self, VALUE rec1, VALUE rec2)
{
    Rectangle *rrec1 = VALUE2Rectangle(rec1);
    Rectangle *rrec2 = VALUE2Rectangle(rec2);
    Rectangle ret = GetCollisionRec(*rrec1, *rrec2);
    return Rectangle2VALUE(ret);
}


void Init_easy_raylib_module_shapes(void)
{
    W(SetShapesTexture, 2);
    W(GetShapesTexture, 0);
    W(GetShapesTextureRectangle, 0);

    /* Basic shapes */
    W(DrawPixel, 3);
    W(DrawPixelV, 2);

    W(DrawLine, 5);
    W(DrawLineV, 3);
    W(DrawLineEx, 4);
    W(DrawLineStrip, 3);
    W(DrawLineBezier, 4);
    W(DrawLineDashed, 5);

    W(DrawCircle, 4);
    W(DrawCircleV, 3);
    W(DrawCircleGradient, 4);
    W(DrawCircleSector, 6);
    W(DrawCircleSectorLines, 6);
    W(DrawCircleSectorLinesEx, 7);
    W(DrawCircleLines, 4);
    W(DrawCircleLinesV, 3);
    W(DrawCircleLinesEx, 4);

    W(DrawEllipse, 5);
    W(DrawEllipseV, 4);
    W(DrawEllipseLines, 5);
    W(DrawEllipseLinesV, 4);
    W(DrawEllipseLinesEx, 5);

    W(DrawRing, 7);
    W(DrawRingLines, 7);
    W(DrawRingLinesEx, 8);

    W(DrawRectangle, 5);
    W(DrawRectangleV, 3);
    W(DrawRectangleRec, 2);
    W(DrawRectanglePro, 4);
    W(DrawRectangleGradientV, 6);
    W(DrawRectangleGradientH, 6);
    W(DrawRectangleGradientEx, 5);
    W(DrawRectangleLines, 5);
    W(DrawRectangleLinesEx, 3);
    W(DrawRectangleRounded, 4);
    W(DrawRectangleRoundedLines, 4);
    W(DrawRectangleRoundedLinesEx, 5);

    W(DrawTriangle, 4);
    W(DrawTriangleLines, 4);
    W(DrawTriangleLinesEx, 5);
    W(DrawTriangleFan, 3);
    W(DrawTriangleStrip, 3);
    W(DrawTriangleGradient, 6);

    W(DrawPoly, 5);
    W(DrawPolyLines, 5);
    W(DrawPolyLinesEx, 6);

    /* Splines */
    W(DrawSplineLinear, 4);
    W(DrawSplineBasis, 4);
    W(DrawSplineCatmullRom, 4);
    W(DrawSplineBezierQuadratic, 4);
    W(DrawSplineBezierCubic, 4);
    W(DrawSplineSegmentLinear, 4);
    W(DrawSplineSegmentBasis, 6);
    W(DrawSplineSegmentCatmullRom, 6);
    W(DrawSplineSegmentBezierQuadratic, 5);
    W(DrawSplineSegmentBezierCubic, 6);

    /* Splines point evaluation */
    W(GetSplinePointLinear, 3);
    W(GetSplinePointBasis, 5);
    W(GetSplinePointCatmullRom, 5);
    W(GetSplinePointBezierQuadratic, 4);
    W(GetSplinePointBezierCubic, 5);

    /* Basic shapes collision detection */
    W(CheckCollisionRecs, 2);
    W(CheckCollisionCircles, 4);
    W(CheckCollisionCircleRec, 3);
    W(CheckCollisionCircleLine, 4);
    W(CheckCollisionPointRec, 2);
    W(CheckCollisionPointCircle, 3);
    W(CheckCollisionPointTriangle, 4);
    W(CheckCollisionPointLine, 4);
    W(CheckCollisionPointPoly, 2);
    W(CheckCollisionLines, 5);
    W(GetCollisionRec, 2);
}
