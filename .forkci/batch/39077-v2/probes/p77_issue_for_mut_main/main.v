struct Foo {
	a [5]i64
}

fn main() {
	mut l := [Foo{}]
	for mut o in l {
		println(sizeof(o))
	}
}
