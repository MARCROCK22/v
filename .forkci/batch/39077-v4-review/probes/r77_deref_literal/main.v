struct Foo {
	a [5]i64
}

fn main() {
	show := fn (mut p &Foo) {
		println(sizeof(*p))
		println(sizeof(p))
	}
	mut p := &Foo{}
	show(mut p)
}
