fn run[T](f fn () T) {
	f()
}

fn main() {
	run(fn () int {
		println('int')
		return 1
	})
	run(fn () {
		println('nothing')
	})
}
