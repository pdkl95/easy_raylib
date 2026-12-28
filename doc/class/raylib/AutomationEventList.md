# AutomationEventList (raylib)

### Class Method List

[`initialize_params`](#automationeventlistinitialize_params), [`new`](#automationeventlistnew)

### Instance Method List

[`bytesize`](#bytesize), [`capacity`](#capacity), [`capacity=`](#capacity_equals), [`copy`](#copy), [`count`](#count), [`count=`](#count_equals), [`events`](#events), [`events=`](#events_equals), [`set`](#set)

## Class Methods

### `AutomationEventList.initialize_params`

```ruby
AutomationEventList.initialize_params
```



Returns `[:capacity, :count, :events]`


### `AutomationEventList.new`

```ruby
AutomationEventList.new()
AutomationEventList.new(capacity, count, events)
AutomationEventList.new([capacity, count, events])
AutomationEventList.new(capacity: UnsignedInteger, count: UnsignedInteger, events: AutomationEvent[])
```



Create a new `AutomationEventList`



## Instance Methods

### `#bytesize`

```ruby
automationeventlist.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#capacity`

```ruby
automationeventlist.capacity
```



Get field `capacity` of `struct AutomationEventList`

Events max entries (MAX_AUTOMATION_EVENTS)


### `#capacity=` {#capacity_equals}

```ruby
automationeventlist.capacity = new_value
```



Set field `capacity` of `struct AutomationEventList` to `new_value`

Events max entries (MAX_AUTOMATION_EVENTS)


### `#copy`

```ruby
automationeventlist.copy( other_object_with_AutomationEventList_getters )
```



Calls `#capacity`, `#count`, `#events` on the given object and writes the returned values to the corresponding attribute on self.


### `#count`

```ruby
automationeventlist.count
```



Get field `count` of `struct AutomationEventList`

Events entries count


### `#count=` {#count_equals}

```ruby
automationeventlist.count = new_value
```



Set field `count` of `struct AutomationEventList` to `new_value`

Events entries count


### `#events`

```ruby
automationeventlist.events
```



Get field `events` of `struct AutomationEventList`

Events entries


### `#events=` {#events_equals}

```ruby
automationeventlist.events = new_value
```



Set field `events` of `struct AutomationEventList` to `new_value`

Events entries


### `#set`

```ruby
automationeventlist.set()
```



Writes the given args to self, similar to `.new`

