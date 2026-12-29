type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn ids() []Id {
	return [Id(1), Id(2)]
}

fn main() {
	println(ids())
	x := ids()
	println(x)
}
