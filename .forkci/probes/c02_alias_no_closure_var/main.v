type Id = int

fn (i Id) str() string {
	return "Id(${int(i)})"
}

fn run[T](x T) []T {
	return [x, x]
}

fn main() {
	r := run(Id(2))
	println(r)
	println(r[0])
	s := run[Id](Id(3))
	println(s)
}
