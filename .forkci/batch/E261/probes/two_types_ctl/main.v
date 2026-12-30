fn run[A, T](a A, f fn (A) T) {
	f(a)
}

fn main() {
	run(3, fn (n int) int {
		println(n)
		return n
	})
}
