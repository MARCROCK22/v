type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

@[assert_continues]
fn check[T](x T, y T) {
	assert x == y
	assert [x] == [y]
}

fn main() {
	check(Id(1), Id(2))
	check(3, 4)
	println('done')
}
