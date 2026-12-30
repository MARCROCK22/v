fn run[T](f fn () T) {
	f()
}

fn hello() {
	println('hello')
}

fn main() {
	run(hello)
}
