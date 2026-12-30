import m



fn main() {
	size := 'mine'
	b := &m.Box{}
	println(b.s())
	println((&m.Box{
		k: 1
	}).s())
	println(size)
}
