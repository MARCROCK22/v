import m

fn main() {
	size := 500
	i := m.Item{}
	for v in [i.shape, i.bare] {
		if v is m.Box {
			b := v
			println(b.v)
		} else {
			println("no variant")
		}
	}
	println(size)
}
