fn give[T](x T) ![]T {
	return [x, x]
}
fn run() ! {
	list := give(1)!
	println('${list[..1]}')
}
fn main() {
	run() or { panic(err) }
}
