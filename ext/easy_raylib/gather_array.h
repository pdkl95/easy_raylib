#ifndef GATHER_ARRAY_H
#define GATHER_ARRAY_H

#define GATHER(type) \
    type *erl_gather_##type##_array2(VALUE list,                        \
                                     int *count,                        \
                                     bool infer_count);                 \
                                                                        \
    static inline type *erl_gather_##type##_array(VALUE list,           \
                                                  int *pcount)          \
    {                                                                   \
        return erl_gather_##type##_array2(list, pcount, true);          \
    }

GATHER(int);
GATHER(uint);
GATHER(float);
GATHER(Vector2);
GATHER(Vector3);
GATHER(Matrix);
GATHER(Color);
GATHER(Image);
GATHER(MaterialMap);
GATHER(ModelAnimation);
GATHER(AutomationEvent);

#undef GATHER

#endif /* GATHER_ARRAY_H */
