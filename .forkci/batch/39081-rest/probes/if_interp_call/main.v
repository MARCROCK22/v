type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn yes() bool {
	return true
}

fn same[T](x T) T {
	return x
}

fn main() {
	println('${if yes() { same(Id(2)) } else { Id(0) }}')
}
