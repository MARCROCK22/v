struct Runner {}

fn (r Runner) run[T](f fn () T) {
	f()
}

fn main() {
	Runner{}.run(fn () {
		println('a')
	})
}
