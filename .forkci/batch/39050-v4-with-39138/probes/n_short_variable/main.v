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
	p := P{1}
	println(wrap(p)[..1].str())
}
