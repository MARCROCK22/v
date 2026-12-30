import m



fn main() {
	b := m.Box{}
	size := 'mine'
	c := m.Box{
		k: size.len
		v: size.len + 1
	}
	println('${b.s()} ${c.s()} ${size}')
}
