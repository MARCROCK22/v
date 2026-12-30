import m

fn main() {
	first := fn () int {
		return 99
	}
	println([2]m.Box{}[1].n)
	println(first())
}
