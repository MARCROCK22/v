import m

fn use1() int {
	value := m.Box1{}
	return value.call(1)
}

fn use2() int {
	value := m.Box2{}
	return value.call(1)
}

fn use3() int {
	value := m.Box3{}
	return value.call(1)
}

fn use4() int {
	value := m.Box4{}
	return value.call(1)
}

fn use5() int {
	value := m.Box5{}
	return value.call(1)
}

fn use6() int {
	value := m.Box6{}
	return value.call(1)
}

fn use7() int {
	value := m.Box7{}
	return value.call(1)
}

fn use8() int {
	value := m.Box8{}
	return value.call(1)
}

fn main() {
	println(use1())
	println(use2())
	println(use3())
	println(use4())
	println(use5())
	println(use6())
	println(use7())
	println(use8())
}
