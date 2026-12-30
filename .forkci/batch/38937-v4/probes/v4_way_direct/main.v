import m



fn main() {
	size := 'mine'
	println(m.Box{}.s())
	println(m.Box{
		k: 1
	}.s())
	println(size)
}
