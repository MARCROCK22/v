import m

type Maker = fn () int

fn show(first Maker) int {
	return m.Box{}.n * 100 + first()
}

fn main() {
	println(show(fn () int {
		return 99
	}))
}
