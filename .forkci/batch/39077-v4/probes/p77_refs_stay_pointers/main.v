struct Foo {
	a [5]i64
}

fn slot(mut p &Foo) {
	println(sizeof(p))
}

fn plain(p &Foo) {
	println(sizeof(p))
}

fn main() {
	mut p := &Foo{}
	slot(mut p)
	plain(p)
	mut refs := [p]
	for mut r in refs {
		println(sizeof(r))
	}
	println(sizeof(p))
}
