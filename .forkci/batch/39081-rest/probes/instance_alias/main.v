type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(same(x))
}

fn main() {
	show(Id(1))
	show(Tag('a'))
}
