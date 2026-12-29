type Id = int

fn (i Id) str() string {
	return "Id(${int(i)})"
}

fn run[T](x T) []T {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	return pair(x)
}

fn main() {
	println(run(Id(2)))
	r := run(Id(2))
	println(r)
}
