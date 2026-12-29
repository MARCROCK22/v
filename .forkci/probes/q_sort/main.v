type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (a Id) < (b Id) bool {
	return int(a) > int(b)
}

fn list() []Id {
	return [Id(1), Id(3), Id(2)]
}

fn wrap[T](x T, y T) []T {
	return [x, y]
}

fn main() {
	x := list()
	println(x.sorted())
	println(list().sorted())
	println(wrap(Id(1), Id(2)).sorted())
	y := wrap(Id(1), Id(2))
	println(y.sorted())
}
