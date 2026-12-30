import m



fn main() {
	twice := fn (n int) int {
		return n + 100
	}
	println(m.Fn{}.v)
	println(m.Box{}.s())
	println(twice(1))
}
