type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn by_name[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn main() {
	println(by_name(Id(3)))
	x := by_name(Id(3))
	println(x)
}
