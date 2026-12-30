import m

const size = 'mine'

fn use() {
	b := m.Box{}
	println(b.v)
}

fn main() {
	use()
	println(size)
}
