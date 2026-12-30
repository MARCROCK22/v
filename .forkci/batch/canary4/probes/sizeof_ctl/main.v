struct Foo {
	a [5]i64
}

fn main() {
	mut o := Foo{}
	println(sizeof(o))
	o.a[0] = 1
	f := fn [o] () {
		println(sizeof(o))
	}
	f()
	for x in [Foo{}] {
		println(sizeof(x))
	}
}
