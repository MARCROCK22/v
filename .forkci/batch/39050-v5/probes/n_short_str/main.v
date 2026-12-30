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
	println(wrap(P{1})[..1].str())
}
