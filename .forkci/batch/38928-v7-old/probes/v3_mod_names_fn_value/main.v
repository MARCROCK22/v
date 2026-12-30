import shapes

const size = 'mine'
const second = 'mine'
const one = 'mine'

enum Kind {
	x
	y
}

struct Maker {
	z string = 'mine'
}

struct Opts {
	z string = 'mine'
}

fn twice(s string) string {
	return s + s
}

fn six() string {
	return 'mine'
}

fn find(s string) string {
	return s
}

fn with(o Opts) string {
	return o.z
}

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		println(s.v(4))
	}
	println(size + second + one + six() + twice('a') + find('b') + Maker{}.z + with(Opts{}) + int(Kind.y).str())
}
