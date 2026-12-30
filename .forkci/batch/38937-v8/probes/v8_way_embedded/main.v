import m

const size = 'mine'

struct Mine {
	m.Box
}

fn use() {
	b := Mine{}
	println(b.v(4))
}

fn main() {
	use()
	println(size)
}
