import m



fn main() {
	size := 'mine'
	g := m.Gen[string]{}
	println("${g.v} ${g.box.s()}")
	println(size)
}
