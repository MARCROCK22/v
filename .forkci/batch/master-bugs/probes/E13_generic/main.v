type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn run[T](x T) []T {
	return [x, x]
}

fn main() {
	println(run[Id](3))
	x := run[Id](4)
	println(x)
}
