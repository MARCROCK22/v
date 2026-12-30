import m

fn main() {
	mut i := m.Item{}
	i.shape = m.Square{}
	println(i.shape is m.Square)
}
