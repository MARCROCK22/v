type Id = int

fn (i Id) str() string {
	return "Id(${int(i)})"
}

fn run[T](x T) []T {
	return [x, x]
}

fn main() {
	println(run(Id(2)))
}
