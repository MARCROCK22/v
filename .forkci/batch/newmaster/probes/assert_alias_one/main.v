type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	x := Id(1)
	assert x == Id(9)
}
