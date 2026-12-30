@[params]
struct Cfg {
	f fn () int = fn () int {
		size := 3
		return size
	}
}

fn draw(c Cfg) int {
	return c.f()
}

fn main() {
	size := 99
	println(draw())
	println(size)
}
