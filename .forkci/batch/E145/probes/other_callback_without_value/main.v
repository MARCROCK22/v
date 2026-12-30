fn run[T](f fn () T, count int) {
	for _ in 0 .. count {
		f()
	}
}

fn main() {
	run(fn () {
		println('a')
	}, 2)
}
