import m



fn main() {
	for size in ['p', 'q'] {
		println(m.Box{}.s() + ' ${size}')
	}
	for size in 500 .. 502 {
		println(m.Box{}.s() + ' ${size}')
	}
	for size, x in [7] {
		println(m.Box{}.s() + ' ${size} ${x}')
	}
}
