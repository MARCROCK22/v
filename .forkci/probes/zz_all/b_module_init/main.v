fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn init() {
	println(show(1))
}

fn cleanup() {
	println(show(2))
}

fn main() {
	println('main')
}
