struct P {
	x int
}
fn (p P) str() string {
	return 'P${p.x}'
}
fn give[T](x T) ![]T {
	return [x, x]
}
fn run() ! {
	println(give(P{1})![..1].str())
}
fn main() {
	run() or { panic(err) }
}
