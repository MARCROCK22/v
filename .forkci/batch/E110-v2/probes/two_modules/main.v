import m
import k

fn main() {
	first := fn () int {
		return 99
	}
	println(m.Box{}.n)
	println(k.Box{}.n)
	println(first())
}
