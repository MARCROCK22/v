struct Foo {
	a [5]i64
}

fn show(mut p &Foo) {
	println(sizeof(*p))
	println(sizeof(p))
}

fn main() {
	mut p := &Foo{}
	show(mut p)
}
