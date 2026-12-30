import m

fn use1() {
	b := m.Box1{}
	println(b.v())
}

fn use2() {
	b := m.Box2{}
	println(b.v())
}

fn use3() {
	b := m.Box3{}
	println(b.v())
}

fn use4() {
	b := m.Box4{}
	println(b.v())
}

fn main() {
	use1()
	use2()
	use3()
	use4()
}
