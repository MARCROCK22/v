import m

const size = 'mine'

struct Mine {
	box m.Box = m.Box{}
}

fn use() {
	println(Mine{}.box.v(4))
}

fn main() {
	use()
	println(size)
}
