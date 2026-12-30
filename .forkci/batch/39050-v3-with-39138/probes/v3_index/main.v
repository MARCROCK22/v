fn give[T](x T) ![]T {
	return [x, x]
}
fn run() ! {
	println('${give(3)![0]}')
}
fn main() {
	run() or { panic(err) }
}
