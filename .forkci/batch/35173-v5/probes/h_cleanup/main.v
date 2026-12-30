fn show[T](value T) string {
	return 'show ${value}'
}
fn cleanup() { println(show(4)) }
fn main() {
	println('m')
}
