import m

fn show(first fn () int) int {
	return m.draw() * 100 + first()
}

fn main() {
	println(show(fn () int {
		return 99
	}))
}
