import m

fn main() {
	size := 'mine'
	i := m.Item{}
	for v in [i.shape, i.bare] {
		if v is m.Box {
			b := v
			println((b.v as m.Point).x)
		} else {
			println("no variant")
		}
	}
	println(size)
}
