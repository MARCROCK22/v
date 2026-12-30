fn run[T](f fn () T, count int) {
	for _ in 0 .. count {
		f()
	}
}

fn main() {
	run(fn () int {
		println('a')
		return 1
	}, 2)
}
