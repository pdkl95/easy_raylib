#ifndef RAYGUI_EXT_MUTABLE_TYPES_H
#define RAYGUI_EXT_MUTABLE_TYPES_H

extern VALUE mRaylib_cMutableBool;
extern VALUE mRaylib_cMutableInteger;
extern VALUE mRaylib_cMutableFloat;

bool GET_MutableBool(VALUE obj);
void SET_MutableBool(VALUE obj, bool value);
int GET_MutableInteger(VALUE obj);
void SET_MutableInteger(VALUE obj, int value);
float GET_MutableFloat(VALUE obj);
void SET_MutableFloat(VALUE obj, float value);

#endif /*RAYGUI_EXT_MUTABLE_TYPES_H*/
