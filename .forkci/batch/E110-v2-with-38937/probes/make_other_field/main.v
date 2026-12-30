import m

fn main() {
	first := fn () int {
		return 99
	}
	println(m.Box{ k: 1 }.n)
	println(first())
}
