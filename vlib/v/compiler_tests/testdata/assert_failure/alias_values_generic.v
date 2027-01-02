type Id = int

// Only the report of the assert uses this method.
fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn check[T](x T, y T) {
	assert [x] == [y]
}

fn main() {
	check(Id(1), Id(2))
}
