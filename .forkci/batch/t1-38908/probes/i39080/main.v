type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list() []Id {
	return [Id(1)]
}

fn main() {
	x := list()
	assert x == [Id(9)]
}
