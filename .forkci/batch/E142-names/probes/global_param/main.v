import m

fn use1(base int) {
	b := m.Box1{}
	println(b.v())
	println(base)
}

fn use2(base int) {
	b := m.Box2{}
	println(b.v())
	println(base)
}

fn use3(base int) {
	b := m.Box3{}
	println(b.v())
	println(base)
}

fn use4(base int) {
	b := m.Box4{}
	println(b.v())
	println(base)
}

fn main() {
	use1(99)
	use2(99)
	use3(99)
	use4(99)
}
