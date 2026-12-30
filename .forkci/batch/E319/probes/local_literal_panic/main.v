fn main() {
	panic := fn (n int) int {
		return n + 1
	}
	show(panic(4))
}
