struct Foo {
	a [5]i64
}

fn size[T](mut o T) u32 {
	return sizeof(o)
}

fn sizes[T](mut l []T) {
	for mut o in l {
		println(sizeof(o))
		println(sizeof(T))
	}
}

fn main() {
	mut o := Foo{}
	println(size(mut o))
	mut l := [Foo{}]
	sizes(mut l)
	mut b := [u8(1)]
	sizes(mut b)
	println(size(mut l) == sizeof([]Foo))
}
