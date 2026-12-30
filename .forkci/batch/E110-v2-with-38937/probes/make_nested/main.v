import m

fn main() {
	first := fn () int {
		return 99
	}
	println(m.Outer{}.box.n)
	println(first())
}
