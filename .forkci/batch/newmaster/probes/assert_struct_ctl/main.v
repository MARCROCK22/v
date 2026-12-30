struct Id {
	n int
}

fn (i Id) str() string {
	return 'Id(${i.n})'
}

fn list() []Id {
	return [Id{1}]
}

fn main() {
	x := list()
	assert x == [Id{9}]
}
