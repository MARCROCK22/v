import m

const size = 'mine'

fn use() int {
	b := m.Box{}
	return b.v(4)
}

fn main() {
	t := spawn use()
	println(t.wait())
	println(size)
}
