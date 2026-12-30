fn give[T](x T) ![]T {
	return [x, x]
}
fn run() ! {
	text := 'x'
	println('${give(1)![..1]} ${give(text)![1..]}')
}
fn main() {
	run() or { panic(err) }
}
