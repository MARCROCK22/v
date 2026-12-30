type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list() []Id {
	return [Id(1)]
}

fn main() {
	x := list()
	if x.len == 1 {
		assert x == [Id(9)]
	}
}
