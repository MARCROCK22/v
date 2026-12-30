import m

fn main() {
	first := fn () int {
		return 99
	}
	println(m.Box{}.n)
	println(m.Box{}.f())
	println(first())
}
