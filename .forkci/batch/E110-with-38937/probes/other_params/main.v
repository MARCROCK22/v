import m

fn main() {
	first := fn (a int, b int) int {
		return a + b
	}
	println(m.Box{}.n)
	println(first(1, 2))
}
