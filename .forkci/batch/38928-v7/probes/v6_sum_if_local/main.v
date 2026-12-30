import m

fn main() {
	size := 'mine'
	i := m.Item{}
	for v in [i.shape, i.bare] {
		if v is m.Box {
			b := v
			println(b.v is m.Point)
		} else {
			println("no variant")
		}
	}
	println(size)
}
