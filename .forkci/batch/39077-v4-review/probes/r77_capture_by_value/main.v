struct Foo {
	a [5]i64
}

fn show(mut o Foo) {
	f := fn [o] () u32 {
		return sizeof(o)
	}
	println(f())
}

fn main() {
	mut o := Foo{}
	show(mut o)
	mut list := [Foo{}]
	for mut x in list {
		f := fn [x] () u32 {
			return sizeof(x)
		}
		println(f())
	}
}
