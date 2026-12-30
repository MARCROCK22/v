fn run[T](f fn () T) {
	f()
}

fn hello() string {
	println('hello')
	return ''
}

fn main() {
	run(hello)
}
