import m

fn base() int {
	return 99
}

fn use1() {
	b := m.Box1{}
	println(b.v())
	println(base())
}

fn use2() {
	b := m.Box2{}
	println(b.v())
	println(base())
}

fn use3() {
	b := m.Box3{}
	println(b.v())
	println(base())
}

fn use4() {
	b := m.Box4{}
	println(b.v())
	println(base())
}

fn main() {
	use1()
	use2()
	use3()
	use4()
}
