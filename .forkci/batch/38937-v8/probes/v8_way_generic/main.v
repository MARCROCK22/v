import m

const size = 'mine'

fn make[T](x T) T {
	b := m.Box{}
	return b.v(x)
}

fn main() {
	println(make(4))
	println(size)
}
