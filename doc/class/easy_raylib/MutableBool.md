# MutableBool (easy_raylib)

### Class Method List

[`new`](#mutableboolnew)

### Instance Method List

[`false!`](#false_bang), [`false?`](#false_qmark), [`invert`](#invert), [`to_b`](#to_b), [`to_bool`](#to_bool), [`to_i`](#to_i), [`true!`](#true_bang), [`true?`](#true_qmark)

## Class Methods

### `MutableBool.new`

```ruby
MutableBool.new()
```



Create a new `MutableBool`



## Instance Methods

### `#false!` {#false_bang}

```ruby
mutablebool.false!
```



Set self to `false`.


### `#false?` {#false_qmark}

```ruby
mutablebool.false?
```



Returns `true` ie self is currently false.


### `#invert`

```ruby
mutablebool.invert
```



Set self to the opposite boolean state.


### `#to_b`

```ruby
mutablebool.to_b
```



Returns unwrapped `true` (`TrueClass`) or `false` (`FalseClass`).


### `#to_bool`

```ruby
mutablebool.to_bool
```



Returns unwrapped `true` (`TrueClass`) or `false` (`FalseClass`).


### `#to_i`

```ruby
mutablebool.to_i
```



Returns `Integer` 1 or 0 when `#true?` or `#false?`, respectively.


### `#true!` {#true_bang}

```ruby
mutablebool.true!
```



Set self to `true`.


### `#true?` {#true_qmark}

```ruby
mutablebool.true?
```



Returns `true` ie self is currently true.

