type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) label() string {
	return 'label ${int(i)}'
}

fn run[T](x T) {
	next := fn (i Id) Id {
		return i
	}
	println(next(Id(2)))
	println(next(Id(2)).label())
}

fn main() {
	run('s')
}
