import m

fn main() {
	println(plus())
	println(times())
}

fn plus() int {
	value := m.Plus{}
	return value.call(5)
}

fn times() int {
	value := m.Times{}
	return value.call(5)
}
