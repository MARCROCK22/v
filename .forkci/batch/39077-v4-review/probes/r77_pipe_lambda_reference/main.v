struct Foo {
	a [5]i64
}

fn main() {
	println([&Foo{}].map(|x| int(sizeof(x))))
}
