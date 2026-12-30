import m

fn main() {
	mut first := fn () int {
		return 1
	}
	println(m.Box{}.n)
	first = fn () int {
		return 99
	}
	println(m.Box{}.n)
	println(first())
}
