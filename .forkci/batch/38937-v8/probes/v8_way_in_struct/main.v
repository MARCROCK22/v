import m

const size = 'mine'

fn use() {
	b := m.Outer{}
	println(b.box.v(4))
}

fn main() {
	use()
	println(size)
}
