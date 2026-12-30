import m



fn main() {
	size := 'mine'
	x := m.find(0) or { m.Box{}.v }
	println('${x} ${size}')
	y := m.find(0) or {
		println(m.Box{}.s() + ' ${size}')
		0
	}
	println(y)
}
