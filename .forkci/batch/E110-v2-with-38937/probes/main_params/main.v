fn first() int {
	return 3
}

@[params]
struct Cfg {
	n int = first()
}

fn draw(c Cfg) int {
	return c.n
}

fn main() {
	first := fn () int {
		return 99
	}
	println(draw())
	println(first())
}
