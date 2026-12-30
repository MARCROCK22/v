struct Foo {
	a [5]i64
}

fn main() {
	mut o := Foo{}
	f := fn [mut o] () {
		g := fn [mut o] () {
			println(sizeof(o))
		}
		g()
		h := fn [o] () {
			println(sizeof(o))
		}
		h()
	}
	f()
	mut l := [Foo{}]
	for mut x in l {
		g := fn [x] () {
			println(sizeof(x))
		}
		g()
	}
}
