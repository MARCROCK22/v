module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn list() []Id {
	return [Id(1)]
}

@[assert_continues]
pub fn check() {
	x := list()
	assert x == [Id(9)]
	y := Id(1)
	assert y == Id(9)
	assert {'a': y} == {'a': Id(3)}
}

@[assert_continues]
pub fn same[T](a T, b T) {
	assert a == b
}
