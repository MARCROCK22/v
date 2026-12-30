import m

fn use1() {
	base := 99
	b := m.Box1{}
	println(b.v())
	println(base)
}

fn use2() {
	base := 99
	b := m.Box2{}
	println(b.v())
	println(base)
}

fn use3() {
	base := 99
	b := m.Box3{}
	println(b.v())
	println(base)
}

fn use4() {
	base := 99
	b := m.Box4{}
	println(b.v())
	println(base)
}

fn main() {
	use1()
	use2()
	use3()
	use4()
}
