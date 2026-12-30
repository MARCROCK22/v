fn give[T](x T) ![]T {
	return [x, x]
}
fn run() ! {
	println('a ${give(2)![1..]} b')
}
fn main() {
	run() or { panic(err) }
}
