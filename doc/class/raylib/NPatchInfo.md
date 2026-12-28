# NPatchInfo (raylib)

### Class Method List

[`initialize_params`](#npatchinfoinitialize_params), [`new`](#npatchinfonew)

### Instance Method List

[`bottom`](#bottom), [`bottom=`](#bottom_equals), [`bytesize`](#bytesize), [`copy`](#copy), [`layout`](#layout), [`layout=`](#layout_equals), [`left`](#left), [`left=`](#left_equals), [`right`](#right), [`right=`](#right_equals), [`set`](#set), [`source`](#source), [`source=`](#source_equals), [`top`](#top), [`top=`](#top_equals)

## Class Methods

### `NPatchInfo.initialize_params`

```ruby
NPatchInfo.initialize_params
```



Returns `[:source, :left, :top, :right, :bottom, :layout]`


### `NPatchInfo.new`

```ruby
NPatchInfo.new()
NPatchInfo.new(source, left, top, right, bottom, layout)
NPatchInfo.new([source, left, top, right, bottom, layout])
NPatchInfo.new(source: Rectangle, left: Integer, top: Integer, right: Integer, bottom: Integer, layout: Integer)
```



Create a new `NPatchInfo`



## Instance Methods

### `#bottom`

```ruby
npatchinfo.bottom
```



Get field `bottom` of `struct NPatchInfo`

Bottom border offset


### `#bottom=` {#bottom_equals}

```ruby
npatchinfo.bottom = new_value
```



Set field `bottom` of `struct NPatchInfo` to `new_value`

Bottom border offset


### `#bytesize`

```ruby
npatchinfo.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
npatchinfo.copy( other_object_with_NPatchInfo_getters )
```



Calls `#source`, `#left`, `#top`, `#right`, `#bottom`, `#layout` on the given object and writes the returned values to the corresponding attribute on self.


### `#layout`

```ruby
npatchinfo.layout
```



Get field `layout` of `struct NPatchInfo`

Layout of the n-patch: 3x3, 1x3 or 3x1


### `#layout=` {#layout_equals}

```ruby
npatchinfo.layout = new_value
```



Set field `layout` of `struct NPatchInfo` to `new_value`

Layout of the n-patch: 3x3, 1x3 or 3x1


### `#left`

```ruby
npatchinfo.left
```



Get field `left` of `struct NPatchInfo`

Left border offset


### `#left=` {#left_equals}

```ruby
npatchinfo.left = new_value
```



Set field `left` of `struct NPatchInfo` to `new_value`

Left border offset


### `#right`

```ruby
npatchinfo.right
```



Get field `right` of `struct NPatchInfo`

Right border offset


### `#right=` {#right_equals}

```ruby
npatchinfo.right = new_value
```



Set field `right` of `struct NPatchInfo` to `new_value`

Right border offset


### `#set`

```ruby
npatchinfo.set()
```



Writes the given args to self, similar to `.new`


### `#source`

```ruby
npatchinfo.source
```



Get field `source` of `struct NPatchInfo`

Texture source rectangle


### `#source=` {#source_equals}

```ruby
npatchinfo.source = new_value
```



Set field `source` of `struct NPatchInfo` to `new_value`

Texture source rectangle


### `#top`

```ruby
npatchinfo.top
```



Get field `top` of `struct NPatchInfo`

Top border offset


### `#top=` {#top_equals}

```ruby
npatchinfo.top = new_value
```



Set field `top` of `struct NPatchInfo` to `new_value`

Top border offset

