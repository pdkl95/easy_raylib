# AutomationEvent (raylib)

### Class Method List

[`initialize_params`](#automationeventinitialize_params), [`new`](#automationeventnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`frame`](#frame), [`frame=`](#frame_equals), [`params`](#params), [`params=`](#params_equals), [`set`](#set), [`type`](#type), [`type=`](#type_equals)

## Class Methods

### `AutomationEvent.initialize_params`

```ruby
AutomationEvent.initialize_params
```



Returns `[:frame, :type, :params]`


### `AutomationEvent.new`

```ruby
AutomationEvent.new()
AutomationEvent.new(frame, type, params)
AutomationEvent.new([frame, type, params])
AutomationEvent.new(frame: UnsignedInteger, type: UnsignedInteger, params: Integer[4])
```



Create a new `AutomationEvent`



## Instance Methods

### `#bytesize`

```ruby
automationevent.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
automationevent.copy( other_object_with_AutomationEvent_getters )
```



Calls `#frame`, `#type`, `#params` on the given object and writes the returned values to the corresponding attribute on self.


### `#frame`

```ruby
automationevent.frame
```



Get field `frame` of `struct AutomationEvent`

Event frame


### `#frame=` {#frame_equals}

```ruby
automationevent.frame = new_value
```



Set field `frame` of `struct AutomationEvent` to `new_value`

Event frame


### `#params`

```ruby
automationevent.params
```



Get field `params` of `struct AutomationEvent`

Event parameters (if required)


### `#params=` {#params_equals}

```ruby
automationevent.params = new_value
```



Set field `params` of `struct AutomationEvent` to `new_value`

Event parameters (if required)


### `#set`

```ruby
automationevent.set()
```



Writes the given args to self, similar to `.new`


### `#type`

```ruby
automationevent.type
```



Get field `type` of `struct AutomationEvent`

Event type (AutomationEventType)


### `#type=` {#type_equals}

```ruby
automationevent.type = new_value
```



Set field `type` of `struct AutomationEvent` to `new_value`

Event type (AutomationEventType)

