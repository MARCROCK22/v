@[assert_continues]
fn check[T](x T, y T) {
	assert x == y
	println('after ${x}')
}

fn test_generic() {
	check(1, 2)
	check('a', 'b')
	println('end')
}
