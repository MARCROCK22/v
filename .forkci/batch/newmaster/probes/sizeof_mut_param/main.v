struct Foo {
	a [5]i64
}

fn param(mut o Foo) {
	println(sizeof(o))
	o = Foo{}
}

fn main() {
	mut o := Foo{}
	param(mut o)
}
