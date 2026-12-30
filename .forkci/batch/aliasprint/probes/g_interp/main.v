type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn list[T](x T) []T {
	return [x, x]
}

fn nested[T](x T) [][]T {
	return [[x], [x]]
}

fn fixed[T](x T) [2]T {
	return [x, x]!
}

fn by[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn by_list[T](x T) map[string][]T {
	return {
		'k': [x]
	}
}

fn keyed[T](x T) map[T]string {
	return {
		x: 'v'
	}
}

fn opt[T](x T) ?T {
	return x
}

fn opts[T](x T) ?[]T {
	return [x]
}

fn res[T](x T) ![]T {
	return [x]
}

fn main() {
	yes := true
	println(yes)
	println('0 ${list(Id(1))}')
	println('1 ${nested(Id(1))}')
	println('2 ${fixed(Id(1))}')
	println('3 ${by(Id(3))}')
	println('4 ${by_list(Id(3))}')
	println('5 ${keyed(Id(4))}')
	println('6 ${opt(Id(5))}')
	println('7 ${opts(Id(6))}')
	println('8 ${res(Id(7)) or { [] }}')
	println('9 ${opts(Id(6)) or { [] }}')
	println('10 ${nested(Id(1))[0]}')
	println('11 ${by_list(Id(3))['k']}')
	println('12 ${list(Id(1))[..1]}')
	println('13 ${(list(Id(1)))}')
	println('14 ${unsafe { list(Id(1)) }}')
	println('15 ${Holder[Id]{8}.all()}')
	println('16 ${list[Id](9)}')
	println('17 ${list(list(Id(1)))}')
	println('18 ${list(list(Id(1))[0])}')
}
