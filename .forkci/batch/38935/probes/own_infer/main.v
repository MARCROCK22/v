type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list[T](x T) []T {
	return [x, x]
}

fn name[T](x T) string {
	return typeof(x).name
}

fn main() {
	println(name(list(Id(1))))
	println(list(list(Id(1))))
	x := list(Id(1))
	println(list(x))
}
