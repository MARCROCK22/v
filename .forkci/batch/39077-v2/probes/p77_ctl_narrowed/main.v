struct Foo {
	a [5]i64
}

type Any = Foo | u8

fn run(mut v Any) {
	if v is Foo {
		println(sizeof(v))
	}
	match v {
		Foo { println(sizeof(v)) }
		u8 { println(sizeof(v)) }
	}
}

fn main() {
	mut v := Any(Foo{})
	run(mut v)
	mut l := [Any(u8(1))]
	for mut x in l {
		if x is u8 {
			println(sizeof(x))
		}
	}
}
