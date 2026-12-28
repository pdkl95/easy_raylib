#ifndef EASY_RAYLIB_RAYLIB_STRUCT_AUTOMATION_EVENT_LIST_H
#define EASY_RAYLIB_RAYLIB_STRUCT_AUTOMATION_EVENT_LIST_H

extern VALUE mRaylib_cAutomationEventList;
extern const rb_data_type_t erl_AutomationEventList_type;

typedef struct AutomationEventListWrap {
    AutomationEventList event_list;
    VALUE events;
} AutomationEventListWrap;

static inline AutomationEventListWrap *VALUE2AutomationEventListWrap(VALUE event_list)
{
    AutomationEventListWrap *wrap;
    TypedData_Get_Struct(event_list,
                         AutomationEventListWrap,
                         &erl_AutomationEventList_type,
                         wrap);
    return wrap;
}

static inline AutomationEventList *VALUE2AutomationEventList(VALUE map)
{
    AutomationEventListWrap *wrap = VALUE2AutomationEventListWrap(map);
    return &wrap->event_list;
}

VALUE AutomationEventList2VALUE(AutomationEventList automationeventlist);

void Init_easy_raylib_raylib_struct_automation_event_list(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_AUTOMATION_EVENT_LIST_H*/
