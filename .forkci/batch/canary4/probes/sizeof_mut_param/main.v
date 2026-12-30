struct Foo {
	a [5]i64
}

fn param(mut o Foo) {
	o.a[0] = 1
	println(sizeof(o))
}

fn main() {
	mut o := Foo{}
	param(mut o)
}
