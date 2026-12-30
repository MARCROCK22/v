type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn maybe() ?Id {
	return Id(2)
}

fn main() {
	println(maybe() or { Id(0) })
}
