# VrDeviceInfo (raylib)

### Class Method List

[`initialize_params`](#vrdeviceinfoinitialize_params), [`new`](#vrdeviceinfonew)

### Instance Method List

[`bytesize`](#bytesize), [`chromaAbCorrection`](#chromaabcorrection), [`chromaAbCorrection=`](#chromaabcorrection_equals), [`copy`](#copy), [`eyeToScreenDistance`](#eyetoscreendistance), [`eyeToScreenDistance=`](#eyetoscreendistance_equals), [`hResolution`](#hresolution), [`hResolution=`](#hresolution_equals), [`hScreenSize`](#hscreensize), [`hScreenSize=`](#hscreensize_equals), [`interpupillaryDistance`](#interpupillarydistance), [`interpupillaryDistance=`](#interpupillarydistance_equals), [`lensDistortionValues`](#lensdistortionvalues), [`lensDistortionValues=`](#lensdistortionvalues_equals), [`lensSeparationDistance`](#lensseparationdistance), [`lensSeparationDistance=`](#lensseparationdistance_equals), [`set`](#set), [`vResolution`](#vresolution), [`vResolution=`](#vresolution_equals), [`vScreenSize`](#vscreensize), [`vScreenSize=`](#vscreensize_equals)

## Class Methods

### `VrDeviceInfo.initialize_params`

```ruby
VrDeviceInfo.initialize_params
```



Returns `[:hResolution, :vResolution, :hScreenSize, :vScreenSize, :eyeToScreenDistance, :lensSeparationDistance, :interpupillaryDistance, :lensDistortionValues, :chromaAbCorrection]`


### `VrDeviceInfo.new`

```ruby
VrDeviceInfo.new()
VrDeviceInfo.new(hResolution, vResolution, hScreenSize, vScreenSize, eyeToScreenDistance, lensSeparationDistance, interpupillaryDistance, lensDistortionValues, chromaAbCorrection)
VrDeviceInfo.new([hResolution, vResolution, hScreenSize, vScreenSize, eyeToScreenDistance, lensSeparationDistance, interpupillaryDistance, lensDistortionValues, chromaAbCorrection])
VrDeviceInfo.new(hResolution: Integer, vResolution: Integer, hScreenSize: Float, vScreenSize: Float, eyeToScreenDistance: Float, lensSeparationDistance: Float, interpupillaryDistance: Float, lensDistortionValues: Float[4], chromaAbCorrection: Float[4])
```



Create a new `VrDeviceInfo`



## Instance Methods

### `#bytesize`

```ruby
vrdeviceinfo.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#chromaAbCorrection`

```ruby
vrdeviceinfo.chromaAbCorrection
```



Get field `chromaAbCorrection` of `struct VrDeviceInfo`

Chromatic aberration correction parameters


### `#chromaAbCorrection=` {#chromaabcorrection_equals}

```ruby
vrdeviceinfo.chromaAbCorrection = new_value
```



Set field `chromaAbCorrection` of `struct VrDeviceInfo` to `new_value`

Chromatic aberration correction parameters


### `#copy`

```ruby
vrdeviceinfo.copy( other_object_with_VrDeviceInfo_getters )
```



Calls `#hResolution`, `#vResolution`, `#hScreenSize`, `#vScreenSize`, `#eyeToScreenDistance`, `#lensSeparationDistance`, `#interpupillaryDistance`, `#lensDistortionValues`, `#chromaAbCorrection` on the given object and writes the returned values to the corresponding attribute on self.


### `#eyeToScreenDistance`

```ruby
vrdeviceinfo.eyeToScreenDistance
```



Get field `eyeToScreenDistance` of `struct VrDeviceInfo`

Distance between eye and display in meters


### `#eyeToScreenDistance=` {#eyetoscreendistance_equals}

```ruby
vrdeviceinfo.eyeToScreenDistance = new_value
```



Set field `eyeToScreenDistance` of `struct VrDeviceInfo` to `new_value`

Distance between eye and display in meters


### `#hResolution`

```ruby
vrdeviceinfo.hResolution
```



Get field `hResolution` of `struct VrDeviceInfo`

Horizontal resolution in pixels


### `#hResolution=` {#hresolution_equals}

```ruby
vrdeviceinfo.hResolution = new_value
```



Set field `hResolution` of `struct VrDeviceInfo` to `new_value`

Horizontal resolution in pixels


### `#hScreenSize`

```ruby
vrdeviceinfo.hScreenSize
```



Get field `hScreenSize` of `struct VrDeviceInfo`

Horizontal size in meters


### `#hScreenSize=` {#hscreensize_equals}

```ruby
vrdeviceinfo.hScreenSize = new_value
```



Set field `hScreenSize` of `struct VrDeviceInfo` to `new_value`

Horizontal size in meters


### `#interpupillaryDistance`

```ruby
vrdeviceinfo.interpupillaryDistance
```



Get field `interpupillaryDistance` of `struct VrDeviceInfo`

IPD (distance between pupils) in meters


### `#interpupillaryDistance=` {#interpupillarydistance_equals}

```ruby
vrdeviceinfo.interpupillaryDistance = new_value
```



Set field `interpupillaryDistance` of `struct VrDeviceInfo` to `new_value`

IPD (distance between pupils) in meters


### `#lensDistortionValues`

```ruby
vrdeviceinfo.lensDistortionValues
```



Get field `lensDistortionValues` of `struct VrDeviceInfo`

Lens distortion constant parameters


### `#lensDistortionValues=` {#lensdistortionvalues_equals}

```ruby
vrdeviceinfo.lensDistortionValues = new_value
```



Set field `lensDistortionValues` of `struct VrDeviceInfo` to `new_value`

Lens distortion constant parameters


### `#lensSeparationDistance`

```ruby
vrdeviceinfo.lensSeparationDistance
```



Get field `lensSeparationDistance` of `struct VrDeviceInfo`

Lens separation distance in meters


### `#lensSeparationDistance=` {#lensseparationdistance_equals}

```ruby
vrdeviceinfo.lensSeparationDistance = new_value
```



Set field `lensSeparationDistance` of `struct VrDeviceInfo` to `new_value`

Lens separation distance in meters


### `#set`

```ruby
vrdeviceinfo.set()
```



Writes the given args to self, similar to `.new`


### `#vResolution`

```ruby
vrdeviceinfo.vResolution
```



Get field `vResolution` of `struct VrDeviceInfo`

Vertical resolution in pixels


### `#vResolution=` {#vresolution_equals}

```ruby
vrdeviceinfo.vResolution = new_value
```



Set field `vResolution` of `struct VrDeviceInfo` to `new_value`

Vertical resolution in pixels


### `#vScreenSize`

```ruby
vrdeviceinfo.vScreenSize
```



Get field `vScreenSize` of `struct VrDeviceInfo`

Vertical size in meters


### `#vScreenSize=` {#vscreensize_equals}

```ruby
vrdeviceinfo.vScreenSize = new_value
```



Set field `vScreenSize` of `struct VrDeviceInfo` to `new_value`

Vertical size in meters

