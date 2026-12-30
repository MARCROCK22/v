struct Foo {
	x int
}

fn getx(f &Foo) int {
	return f.x
}

fn par(mut o Foo) {
	println(getx(dump(o)))
}

fn main() {
	mut o := Foo{
		x: 5
	}
	println(getx(dump(o)))
	par(mut o)
	f := fn [mut o] () {
		println(getx(dump(o)))
	}
	f()
}
