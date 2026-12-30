struct P {
	x int
}
fn (p P) str() string {
	return 'P${p.x}'
}
fn wrap[T](x T) []T {
	return [x, x]
}
fn main() {
	list := wrap(P{1})
	println(list[..1].str())
}
