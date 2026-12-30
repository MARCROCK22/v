fn give[T](x T) ![]T {
	return [x, x]
}
fn show[T](x T) !string {
	return '${give(x)![..1]}'
}
fn run() ! {
	println(show(4)!)
	println(show('x')!)
}
fn main() {
	run() or { panic(err) }
}
