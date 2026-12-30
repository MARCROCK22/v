struct Foo {
	a [5]i64
}

fn value(o Foo) {
	println(sizeof(o))
}

fn list(a []int) {
	println(sizeof(a) == sizeof([]int))
}

fn main() {
	o := Foo{}
	println(sizeof(o))
	value(o)
	list([1])
	mut l := [Foo{}]
	for x in l {
		println(sizeof(x))
	}
	for mut x in l {
		_ = x
	}
	x := u8(1)
	println(sizeof(x))
	println(sizeof(Foo))
}
