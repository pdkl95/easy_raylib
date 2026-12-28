# StyleLoader (easy_raylib)

Load `.rgs` style files.

`StyleLoader` is not automatically loaded. Use this `require` Before using it.

```ruby
require 'easy_raylib/style_loader'
```


### Class Method List

[`currentStyle`](#styleloadercurrentstyle), [`default_style`](#styleloaderdefault_style), [`load_rgs`](#styleloaderload_rgs)

### Instance Method List

[`load!`](#load_bang), [`name`](#name)

## Class Methods

### `StyleLoader.currentStyle`

```ruby
StyleLoader.currentStyle
```



Returns the most recently loaded style.


### `StyleLoader.default_style`

```ruby
StyleLoader.default_style
```



Returns a `StyleLoader` that loads the raygui default style.


### `StyleLoader.load_rgs`

```ruby
StyleLoader.load_rgs(path, name)
```



Returns a `StyleLoader` with the given `name` that loads the `.rgs` file at `path`.



## Instance Methods

### `#load!` {#load_bang}

```ruby
styleloader.load!
```



Loads the style. Sets [`EasyRylib.currentStyle`](#styleloadercurrentstyle) to this style after loading.


### `#name`

```ruby
styleloader.name
```



Returns the name of the style.

