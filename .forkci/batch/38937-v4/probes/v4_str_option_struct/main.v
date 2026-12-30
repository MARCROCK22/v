import m

fn main() {
	size := 'mine'
	b := m.Box{}
	println((b.v or { panic("none") }).x)
	println(size)
}
