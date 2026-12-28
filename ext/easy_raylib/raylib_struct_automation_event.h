#ifndef EASY_RAYLIB_RAYLIB_STRUCT_AUTOMATION_EVENT_H
#define EASY_RAYLIB_RAYLIB_STRUCT_AUTOMATION_EVENT_H

extern VALUE mRaylib_cAutomationEvent;
extern const rb_data_type_t erl_AutomationEvent_type;
extern const rb_data_type_t erl_AutomationEvent_wraponly_type;

static inline AutomationEvent *VALUE2AutomationEvent(VALUE automation_event)
{
    AutomationEvent *event;
    TypedData_Get_Struct(automation_event,
                         AutomationEvent,
                         &erl_AutomationEvent_type,
                         event);
    return event;
}

static inline VALUE AutomationEventWrapVALUE(AutomationEvent *event)
{
    return TypedData_Wrap_Struct(mRaylib_cAutomationEvent, &erl_AutomationEvent_wraponly_type, event);
}

VALUE AutomationEvent2VALUE(AutomationEvent event);

void Init_easy_raylib_raylib_struct_automation_event(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_AUTOMATION_EVENT_H*/
