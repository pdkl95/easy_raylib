# PhysicsBodyData (physac)

### Class Method List

[`initialize_params`](#physicsbodydatainitialize_params), [`new`](#physicsbodydatanew)

### Instance Method List

[`angularVelocity`](#angularvelocity), [`angularVelocity=`](#angularvelocity_equals), [`bytesize`](#bytesize), [`copy`](#copy), [`dynamicFriction`](#dynamicfriction), [`dynamicFriction=`](#dynamicfriction_equals), [`enabled`](#enabled), [`enabled=`](#enabled_equals), [`force`](#force), [`force=`](#force_equals), [`freezeOrient`](#freezeorient), [`freezeOrient=`](#freezeorient_equals), [`id`](#id), [`id=`](#id_equals), [`inertia`](#inertia), [`inertia=`](#inertia_equals), [`inverseInertia`](#inverseinertia), [`inverseInertia=`](#inverseinertia_equals), [`inverseMass`](#inversemass), [`inverseMass=`](#inversemass_equals), [`isGrounded`](#isgrounded), [`isGrounded=`](#isgrounded_equals), [`mass`](#mass), [`mass=`](#mass_equals), [`orient`](#orient), [`orient=`](#orient_equals), [`position`](#position), [`position=`](#position_equals), [`restitution`](#restitution), [`restitution=`](#restitution_equals), [`set`](#set), [`shape`](#shape), [`shape=`](#shape_equals), [`staticFriction`](#staticfriction), [`staticFriction=`](#staticfriction_equals), [`torque`](#torque), [`torque=`](#torque_equals), [`useGravity`](#usegravity), [`useGravity=`](#usegravity_equals), [`velocity`](#velocity), [`velocity=`](#velocity_equals)

## Class Methods

### `PhysicsBodyData.initialize_params`

```ruby
PhysicsBodyData.initialize_params
```



Returns `[:id, :enabled, :position, :velocity, :force, :angularVelocity, :torque, :orient, :inertia, :inverseInertia, :mass, :inverseMass, :staticFriction, :dynamicFriction, :restitution, :useGravity, :isGrounded, :freezeOrient, :shape]`


### `PhysicsBodyData.new`

```ruby
PhysicsBodyData.new()
PhysicsBodyData.new(id, enabled, position, velocity, force, angularVelocity, torque, orient, inertia, inverseInertia, mass, inverseMass, staticFriction, dynamicFriction, restitution, useGravity, isGrounded, freezeOrient, shape)
PhysicsBodyData.new([id, enabled, position, velocity, force, angularVelocity, torque, orient, inertia, inverseInertia, mass, inverseMass, staticFriction, dynamicFriction, restitution, useGravity, isGrounded, freezeOrient, shape])
PhysicsBodyData.new(id: UnsignedInteger, enabled: bool, position: Vector2, velocity: Vector2, force: Vector2, angularVelocity: Float, torque: Float, orient: Float, inertia: Float, inverseInertia: Float, mass: Float, inverseMass: Float, staticFriction: Float, dynamicFriction: Float, restitution: Float, useGravity: bool, isGrounded: bool, freezeOrient: bool, shape: PhysicsShape)
```



Create a new `PhysicsBodyData`



## Instance Methods

### `#angularVelocity`

```ruby
physicsbodydata.angularVelocity
```



Get field `angularVelocity` of `struct PhysicsBodyData`

Current angular velocity applied to orient


### `#angularVelocity=` {#angularvelocity_equals}

```ruby
physicsbodydata.angularVelocity = new_value
```



Set field `angularVelocity` of `struct PhysicsBodyData` to `new_value`

Current angular velocity applied to orient


### `#bytesize`

```ruby
physicsbodydata.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
physicsbodydata.copy( other_object_with_PhysicsBodyData_getters )
```



Calls `#id`, `#enabled`, `#position`, `#velocity`, `#force`, `#angularVelocity`, `#torque`, `#orient`, `#inertia`, `#inverseInertia`, `#mass`, `#inverseMass`, `#staticFriction`, `#dynamicFriction`, `#restitution`, `#useGravity`, `#isGrounded`, `#freezeOrient`, `#shape` on the given object and writes the returned values to the corresponding attribute on self.


### `#dynamicFriction`

```ruby
physicsbodydata.dynamicFriction
```



Get field `dynamicFriction` of `struct PhysicsBodyData`

Friction when the body has movement (0 to 1)


### `#dynamicFriction=` {#dynamicfriction_equals}

```ruby
physicsbodydata.dynamicFriction = new_value
```



Set field `dynamicFriction` of `struct PhysicsBodyData` to `new_value`

Friction when the body has movement (0 to 1)


### `#enabled`

```ruby
physicsbodydata.enabled
```



Get field `enabled` of `struct PhysicsBodyData`

Enabled dynamics state (collisions are calculated anyway)


### `#enabled=` {#enabled_equals}

```ruby
physicsbodydata.enabled = new_value
```



Set field `enabled` of `struct PhysicsBodyData` to `new_value`

Enabled dynamics state (collisions are calculated anyway)


### `#force`

```ruby
physicsbodydata.force
```



Get field `force` of `struct PhysicsBodyData`

Current linear force (reset to 0 every step)


### `#force=` {#force_equals}

```ruby
physicsbodydata.force = new_value
```



Set field `force` of `struct PhysicsBodyData` to `new_value`

Current linear force (reset to 0 every step)


### `#freezeOrient`

```ruby
physicsbodydata.freezeOrient
```



Get field `freezeOrient` of `struct PhysicsBodyData`

Physics rotation constraint


### `#freezeOrient=` {#freezeorient_equals}

```ruby
physicsbodydata.freezeOrient = new_value
```



Set field `freezeOrient` of `struct PhysicsBodyData` to `new_value`

Physics rotation constraint


### `#id`

```ruby
physicsbodydata.id
```



Get field `id` of `struct PhysicsBodyData`

Unique identifier


### `#id=` {#id_equals}

```ruby
physicsbodydata.id = new_value
```



Set field `id` of `struct PhysicsBodyData` to `new_value`

Unique identifier


### `#inertia`

```ruby
physicsbodydata.inertia
```



Get field `inertia` of `struct PhysicsBodyData`

Moment of inertia


### `#inertia=` {#inertia_equals}

```ruby
physicsbodydata.inertia = new_value
```



Set field `inertia` of `struct PhysicsBodyData` to `new_value`

Moment of inertia


### `#inverseInertia`

```ruby
physicsbodydata.inverseInertia
```



Get field `inverseInertia` of `struct PhysicsBodyData`

Inverse value of inertia


### `#inverseInertia=` {#inverseinertia_equals}

```ruby
physicsbodydata.inverseInertia = new_value
```



Set field `inverseInertia` of `struct PhysicsBodyData` to `new_value`

Inverse value of inertia


### `#inverseMass`

```ruby
physicsbodydata.inverseMass
```



Get field `inverseMass` of `struct PhysicsBodyData`

Inverse value of mass


### `#inverseMass=` {#inversemass_equals}

```ruby
physicsbodydata.inverseMass = new_value
```



Set field `inverseMass` of `struct PhysicsBodyData` to `new_value`

Inverse value of mass


### `#isGrounded`

```ruby
physicsbodydata.isGrounded
```



Get field `isGrounded` of `struct PhysicsBodyData`

Physics grounded on other body state


### `#isGrounded=` {#isgrounded_equals}

```ruby
physicsbodydata.isGrounded = new_value
```



Set field `isGrounded` of `struct PhysicsBodyData` to `new_value`

Physics grounded on other body state


### `#mass`

```ruby
physicsbodydata.mass
```



Get field `mass` of `struct PhysicsBodyData`

Physics body mass


### `#mass=` {#mass_equals}

```ruby
physicsbodydata.mass = new_value
```



Set field `mass` of `struct PhysicsBodyData` to `new_value`

Physics body mass


### `#orient`

```ruby
physicsbodydata.orient
```



Get field `orient` of `struct PhysicsBodyData`

Rotation in radians


### `#orient=` {#orient_equals}

```ruby
physicsbodydata.orient = new_value
```



Set field `orient` of `struct PhysicsBodyData` to `new_value`

Rotation in radians


### `#position`

```ruby
physicsbodydata.position
```



Get field `position` of `struct PhysicsBodyData`

Physics body shape pivot


### `#position=` {#position_equals}

```ruby
physicsbodydata.position = new_value
```



Set field `position` of `struct PhysicsBodyData` to `new_value`

Physics body shape pivot


### `#restitution`

```ruby
physicsbodydata.restitution
```



Get field `restitution` of `struct PhysicsBodyData`

Restitution coefficient of the body (0 to 1)


### `#restitution=` {#restitution_equals}

```ruby
physicsbodydata.restitution = new_value
```



Set field `restitution` of `struct PhysicsBodyData` to `new_value`

Restitution coefficient of the body (0 to 1)


### `#set`

```ruby
physicsbodydata.set()
```



Writes the given args to self, similar to `.new`


### `#shape`

```ruby
physicsbodydata.shape
```



Get field `shape` of `struct PhysicsBodyData`

Physics body shape information (type, radius, vertices, transform)


### `#shape=` {#shape_equals}

```ruby
physicsbodydata.shape = new_value
```



Set field `shape` of `struct PhysicsBodyData` to `new_value`

Physics body shape information (type, radius, vertices, transform)


### `#staticFriction`

```ruby
physicsbodydata.staticFriction
```



Get field `staticFriction` of `struct PhysicsBodyData`

Friction when the body has not movement (0 to 1)


### `#staticFriction=` {#staticfriction_equals}

```ruby
physicsbodydata.staticFriction = new_value
```



Set field `staticFriction` of `struct PhysicsBodyData` to `new_value`

Friction when the body has not movement (0 to 1)


### `#torque`

```ruby
physicsbodydata.torque
```



Get field `torque` of `struct PhysicsBodyData`

Current angular force (reset to 0 every step)


### `#torque=` {#torque_equals}

```ruby
physicsbodydata.torque = new_value
```



Set field `torque` of `struct PhysicsBodyData` to `new_value`

Current angular force (reset to 0 every step)


### `#useGravity`

```ruby
physicsbodydata.useGravity
```



Get field `useGravity` of `struct PhysicsBodyData`

Apply gravity force to dynamics


### `#useGravity=` {#usegravity_equals}

```ruby
physicsbodydata.useGravity = new_value
```



Set field `useGravity` of `struct PhysicsBodyData` to `new_value`

Apply gravity force to dynamics


### `#velocity`

```ruby
physicsbodydata.velocity
```



Get field `velocity` of `struct PhysicsBodyData`

Current linear velocity applied to position


### `#velocity=` {#velocity_equals}

```ruby
physicsbodydata.velocity = new_value
```



Set field `velocity` of `struct PhysicsBodyData` to `new_value`

Current linear velocity applied to position

