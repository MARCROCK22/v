struct Base {
	n int
}

fn (b Base) plus(x int) int {
	return b.n + x
}

struct User {
	Base
	name string
}

fn main() {
	u := User{Base{3}, 'u'}
	p := &u
	f := p.plus
	println(f(4))
}
