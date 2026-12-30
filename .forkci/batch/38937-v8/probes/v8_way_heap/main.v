import m

const size = 'mine'

fn use() &m.Box {
	return &m.Box{}
}

fn main() {
	println(use().v(4))
	println(size)
}
