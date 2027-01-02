type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

@[assert_continues]
fn check() {
	x := [Id(1)]
	assert x == [Id(2)], 'x is ${x}'
}

fn main() {
	check()
	println('done')
}
