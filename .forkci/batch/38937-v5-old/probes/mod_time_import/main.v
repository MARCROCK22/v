import m

fn main() {
	b := m.Box{}
	println(b.v)
	println(b.w)
	println(b.x)
	println(b.y.unix())
	println(b.z)
}
