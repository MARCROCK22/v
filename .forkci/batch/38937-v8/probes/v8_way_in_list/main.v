import m

const size = 'mine'

fn use() {
	b := m.Box{}
	println(b.v[0](4))
}

fn main() {
	use()
	println(size)
}
