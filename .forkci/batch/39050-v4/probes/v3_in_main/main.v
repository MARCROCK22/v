fn give[T](x T) ![]T {
	return [x, x]
}
fn main() {
	println('${give(1)![..1]}')
}
