import m

fn main() {
	b := m.Box{}
	println(b.n is m.Mode)
	if b.n is m.Mode {
		println(b.n)
	}
}
