type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list() []Id {
	return [Id(1)]
}

fn test_list() {
	x := list()
	assert x == [Id(9)], 'x: ${x}'
}

fn test_one() {
	assert Id(1) == Id(2)
}
