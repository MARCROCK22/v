struct P {
	x int
}
fn (p P) str() string {
	return 'P${p.x}'
}
fn same[T](x T) T {
	return x
}
fn main() {
	println(same([P{1}])[..1].str())
}
