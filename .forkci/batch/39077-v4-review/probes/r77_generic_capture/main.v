struct Foo {
	a [5]i64
}

fn size[T](v T) u32 {
	mut x := v
	f := fn [mut x] [T]() u32 {
		return sizeof(x)
	}
	return f()
}

fn main() {
	println(size(Foo{}))
	println(size(u16(1)))
}
