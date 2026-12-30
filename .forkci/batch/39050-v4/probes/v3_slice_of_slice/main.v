fn give[T](x T) ![]T {
	return [x, x]
}
fn run() ! {
	println('${give(1)![..2][1..]}')
}
fn main() {
	run() or { panic(err) }
}
