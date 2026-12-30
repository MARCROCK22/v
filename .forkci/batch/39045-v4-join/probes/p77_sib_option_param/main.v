struct Foo {
	a [5]i64
}

fn run(mut o ?Foo) {
	println(sizeof(o) == sizeof(?Foo))
}

fn main() {
	mut o := ?Foo(Foo{})
	run(mut o)
}
