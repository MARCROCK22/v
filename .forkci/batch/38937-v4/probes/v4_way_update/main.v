import m



fn main() {
	size := 'mine'
	o := m.Box{
		k: 1
	}
	println(m.Box{
		...o
		k: 3
	}.s())
	println(size)
}
