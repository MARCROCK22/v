import m

fn main() {
	first := fn () int {
		return 99
	}
	println([]m.Box{len: 1}[0].n)
	println(first())
}
