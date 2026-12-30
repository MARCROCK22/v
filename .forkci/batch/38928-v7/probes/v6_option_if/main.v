import m

fn main() {
	i := m.Item{}
	for v in [i.shape, i.bare] {
		if v is m.Box {
			b := v
			println(b.v or { 0 })
		} else {
			println("no variant")
		}
	}
}
