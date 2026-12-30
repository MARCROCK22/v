type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list[T](x T) []T {
	return [x]
}

fn main() {
	x := list(Id(2))
	println(typeof(x).name)
}
