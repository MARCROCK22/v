import m



fn main() {
	size := 'mine'
	defer {
		println(m.Box{}.s() + ' ${size}')
	}
	println(size)
}
