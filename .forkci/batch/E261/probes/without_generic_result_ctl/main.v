fn run[T](a T, f fn (T)) {
	f(a)
}

fn main() {
	run(3, fn (n int) {
		println(n)
	})
}
