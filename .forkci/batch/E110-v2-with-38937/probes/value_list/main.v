import m

fn main() {
	first := fn () int {
		return 99
	}
	println(m.Box{}.n[0]())
	println(first())
}
