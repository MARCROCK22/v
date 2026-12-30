fn give[T](x T) ![]T {
	return [x, x]
}
fn run() ! {
	text := 'x'
	println('${give(text)![..1]}')
}
fn main() {
	run() or { panic(err) }
}
