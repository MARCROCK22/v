import m

fn first() int {
	return 99
}

fn main() {
	mut b := m.Box{}
	println(b.v[1].q)
	println(first())
}
