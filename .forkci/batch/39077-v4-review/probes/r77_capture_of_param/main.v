struct Foo {
	a [5]i64
}

fn show(mut o Foo) {
	f := fn [mut o] () u32 {
		return sizeof(o)
	}
	println(f())
}

fn main() {
	mut o := Foo{}
	show(mut o)
}
