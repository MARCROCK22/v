type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list() []Id {
	return [Id(1)]
}

@[assert_continues]
fn check() {
	x := list()
	assert x == [Id(9)]
	y := Id(1)
	assert y == Id(9)
}

fn main() {
	check()
	println('done')
}
