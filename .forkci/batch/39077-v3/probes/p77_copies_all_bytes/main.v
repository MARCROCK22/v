struct Foo {
	a [5]i64
}

fn copy_bytes(mut to Foo, from Foo) {
	unsafe { vmemcpy(&to, &from, int(sizeof(to))) }
}

fn main() {
	mut o := Foo{}
	copy_bytes(mut o, Foo{[i64(1), 2, 3, 4, 5]!})
	println(o.a)
}
