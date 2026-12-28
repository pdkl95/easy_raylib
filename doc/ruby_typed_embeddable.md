# `RUBY_TYPED_EMBEDDABLE`

## Description

From [the documentation](https://docs.ruby-lang.org/en/master/extension_rdoc.html#c-struct-to-ruby-object):

> `RUBY_TYPED_EMBEDDABLE`
>
> This flag indicates that Ruby may store the C struct inside the object slot, rather than allocate it separately with malloc. However, it is not a guarantee. Ruby may decide not to embed the object. For instance if it’s too large to fit into one of the available slot sizes.
>
> Embedding the C struct inside the object slot reduces pointer chasing, malloc overhead, and improves sweep performance. In some cases, it can also reduce the memory footprint of the object.

This can be a significant performance improvement. It also puts all of the embedded data into the slots used by ruby objects, which can increase the load on the garbage collector. Due to this uncertainty, the default build only enables embedding for a few classes.

## Customizing

```sh
--embed-structs=LIST
```

`LIST` is a comma separated list of class names from the
Embeddable Classes list.

The default build uses:

```sh
--embed-structs=Rectangle,Vector2,Vector3
```

### Embeddable Classes

- `AutomationEvent`
- `BoneInfo`
- `Color`
- `Quaternion`
- `Rectangle`
- `Vector2`
- `Vector3`
- `Vector4`

### Future Releases

Both the list of [Embeddable Classes](#embeddable-classes) and the
subset enabled in the [default build](#customizing) may change in
future releases.
