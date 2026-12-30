import m

struct Maker {}

fn (x Maker) from(n int) int {
	return -1
}

fn main() {
	println(m.Box{}.v)
	println(Maker{}.from(1))
}
