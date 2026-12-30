struct Foo {
	x int
}

fn getx(f &Foo) int {
	return f.x
}

fn main() {
	mut arr := [Foo{
		x: 5
	}]
	for mut o in arr {
		println(getx(dump(o)))
	}
}
