fn same[T](x T) !T {
	return x
}
fn run() ! {
	word := 'hello'
	println('${same(word)![1..3]}')
}
fn main() {
	run() or { panic(err) }
}
