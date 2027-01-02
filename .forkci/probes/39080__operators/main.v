type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

@[assert_continues]
fn check() {
	a := Id(1)
	b := Id(2)
	c := Id(1)
	assert a > b
	assert a >= b
	assert b < a
	assert b <= a
	assert a != c
	assert a == 7
	assert 7 == a
}

fn main() {
	check()
	println('done')
}
