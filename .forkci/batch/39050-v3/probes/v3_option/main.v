fn maybe[T](x T) ?[]T {
	return [x, x]
}
fn run() ? {
	println('${maybe(1)?[..1]}')
}
fn main() {
	run()
}
