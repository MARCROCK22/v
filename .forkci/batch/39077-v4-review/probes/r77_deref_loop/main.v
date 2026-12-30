struct Foo {
	a [5]i64
}

fn main() {
	mut refs := [&Foo{}]
	for mut r in refs {
		println(sizeof(*r))
		println(sizeof(r))
	}
}
