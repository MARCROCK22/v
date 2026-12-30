struct Foo {
	a [5]i64
}

fn (mut o Foo) size() u32 {
	return sizeof(o)
}

fn param(mut o Foo) {
	println(sizeof((o)))
	println(sizeof(o) * 2)
	println([sizeof(o)])
	println('${sizeof(o)}')
	println(sizeof(o) == sizeof(Foo))
	println(sizeof(o.a))
	n := int(sizeof(o))
	println(n)
	if sizeof(o) > 8 {
		println('big')
	}
}

fn main() {
	mut o := Foo{}
	println(o.size())
	param(mut o)
}
