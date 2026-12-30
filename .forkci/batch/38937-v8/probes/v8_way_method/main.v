import m

const size = 'mine'

struct Maker {
	k int
}

fn (x Maker) make() m.Box {
	return m.Box{}
}

fn main() {
	println(Maker{}.make().v(4))
	println(size)
}
