import m

fn main() {
	g := fn () int {
		return 1
	}
	b := m.Box{}
	println(b.v(4) + g())
}
