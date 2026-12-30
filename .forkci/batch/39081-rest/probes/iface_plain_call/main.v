type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

interface Shown {
	str() string
}

fn text(value Shown) string {
	return value.str()
}

fn make() Id {
	return Id(2)
}

fn main() {
	println(text(make()))
}
