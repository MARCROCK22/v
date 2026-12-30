import m

fn main() {
	size := 500
	b := m.Box{}
	println((b.v or { panic("none") }).x)
	println(size)
}
