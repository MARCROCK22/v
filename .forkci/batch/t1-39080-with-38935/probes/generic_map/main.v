type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn check[T](x map[string]T, y map[string]T) {
	assert x == y
}

fn main() {
	check({
		'a': Id(1)
	}, {
		'a': Id(2)
	})
}
