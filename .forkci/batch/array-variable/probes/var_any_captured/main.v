fn main() {
	any := fn (n int) int {
		return n + 1
	}
	f := fn [any] (n int) int {
		return any(n)
	}
	println(f(2))
}
