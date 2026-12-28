# VrStereoConfig (raylib)

### Class Method List

[`initialize_params`](#vrstereoconfiginitialize_params), [`new`](#vrstereoconfignew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`leftLensCenter`](#leftlenscenter), [`leftLensCenter=`](#leftlenscenter_equals), [`leftScreenCenter`](#leftscreencenter), [`leftScreenCenter=`](#leftscreencenter_equals), [`projection`](#projection), [`projection=`](#projection_equals), [`rightLensCenter`](#rightlenscenter), [`rightLensCenter=`](#rightlenscenter_equals), [`rightScreenCenter`](#rightscreencenter), [`rightScreenCenter=`](#rightscreencenter_equals), [`scale`](#scale), [`scale=`](#scale_equals), [`scaleIn`](#scalein), [`scaleIn=`](#scalein_equals), [`set`](#set), [`viewOffset`](#viewoffset), [`viewOffset=`](#viewoffset_equals)

## Class Methods

### `VrStereoConfig.initialize_params`

```ruby
VrStereoConfig.initialize_params
```



Returns `[:projection, :vieOffset, :leftLenseCenter, :rightLenseCenter, :leftScreenCenter, :rightScreenCenter, :scale, :scaleIn]`


### `VrStereoConfig.new`

```ruby
VrStereoConfig.new()
VrStereoConfig.new(projection, vieOffset, leftLenseCenter, rightLenseCenter, leftScreenCenter, rightScreenCenter, scale, scaleIn)
VrStereoConfig.new([projection, vieOffset, leftLenseCenter, rightLenseCenter, leftScreenCenter, rightScreenCenter, scale, scaleIn])
VrStereoConfig.new(projection: Matrix[2], vieOffset: ..., leftLenseCenter: ..., rightLenseCenter: ..., leftScreenCenter: Float[2], rightScreenCenter: Float[2], scale: Float[2], scaleIn: Float[2])
```



Create a new `VrStereoConfig`



## Instance Methods

### `#bytesize`

```ruby
vrstereoconfig.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
vrstereoconfig.copy( other_object_with_VrStereoConfig_getters )
```



Calls `#projection`, `#vieOffset`, `#leftLenseCenter`, `#rightLenseCenter`, `#leftScreenCenter`, `#rightScreenCenter`, `#scale`, `#scaleIn` on the given object and writes the returned values to the corresponding attribute on self.


### `#leftLensCenter`

```ruby
vrstereoconfig.leftLensCenter
```



Get field `leftLensCenter` of `struct VrStereoConfig`

VR left lens center


### `#leftLensCenter=` {#leftlenscenter_equals}

```ruby
vrstereoconfig.leftLensCenter = new_value
```



Set field `leftLensCenter` of `struct VrStereoConfig` to `new_value`

VR left lens center


### `#leftScreenCenter`

```ruby
vrstereoconfig.leftScreenCenter
```



Get field `leftScreenCenter` of `struct VrStereoConfig`

VR left screen center


### `#leftScreenCenter=` {#leftscreencenter_equals}

```ruby
vrstereoconfig.leftScreenCenter = new_value
```



Set field `leftScreenCenter` of `struct VrStereoConfig` to `new_value`

VR left screen center


### `#projection`

```ruby
vrstereoconfig.projection
```



Get field `projection` of `struct VrStereoConfig`

VR projection matrices (per eye)


### `#projection=` {#projection_equals}

```ruby
vrstereoconfig.projection = new_value
```



Set field `projection` of `struct VrStereoConfig` to `new_value`

VR projection matrices (per eye)


### `#rightLensCenter`

```ruby
vrstereoconfig.rightLensCenter
```



Get field `rightLensCenter` of `struct VrStereoConfig`

VR right lens center


### `#rightLensCenter=` {#rightlenscenter_equals}

```ruby
vrstereoconfig.rightLensCenter = new_value
```



Set field `rightLensCenter` of `struct VrStereoConfig` to `new_value`

VR right lens center


### `#rightScreenCenter`

```ruby
vrstereoconfig.rightScreenCenter
```



Get field `rightScreenCenter` of `struct VrStereoConfig`

VR right screen center


### `#rightScreenCenter=` {#rightscreencenter_equals}

```ruby
vrstereoconfig.rightScreenCenter = new_value
```



Set field `rightScreenCenter` of `struct VrStereoConfig` to `new_value`

VR right screen center


### `#scale`

```ruby
vrstereoconfig.scale
```



Get field `scale` of `struct VrStereoConfig`

VR distortion scale


### `#scale=` {#scale_equals}

```ruby
vrstereoconfig.scale = new_value
```



Set field `scale` of `struct VrStereoConfig` to `new_value`

VR distortion scale


### `#scaleIn`

```ruby
vrstereoconfig.scaleIn
```



Get field `scaleIn` of `struct VrStereoConfig`

VR distortion scale in


### `#scaleIn=` {#scalein_equals}

```ruby
vrstereoconfig.scaleIn = new_value
```



Set field `scaleIn` of `struct VrStereoConfig` to `new_value`

VR distortion scale in


### `#set`

```ruby
vrstereoconfig.set()
```



Writes the given args to self, similar to `.new`


### `#viewOffset`

```ruby
vrstereoconfig.viewOffset
```



Get field `viewOffset` of `struct VrStereoConfig`

VR view offset matrices (per eye)


### `#viewOffset=` {#viewoffset_equals}

```ruby
vrstereoconfig.viewOffset = new_value
```



Set field `viewOffset` of `struct VrStereoConfig` to `new_value`

VR view offset matrices (per eye)

