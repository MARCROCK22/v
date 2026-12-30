import m

fn show(first fn () int) int {
	return m.Box{}.n * 100 + first()
}

fn main() {
	println(show(fn () int {
		return 99
	}))
}
