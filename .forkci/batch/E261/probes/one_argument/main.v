fn run[T](f fn () T) {
	f()
}

fn main() {
	run(fn () {
		println('a')
	})
}
