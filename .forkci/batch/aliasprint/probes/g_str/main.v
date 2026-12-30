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
	println(list(Id(1)).str())
	println(nested(Id(1)).str())
	println(fixed(Id(1)).str())
	println(by(Id(3)).str())
	println(by_list(Id(3)).str())
	println(keyed(Id(4)).str())
	println((res(Id(7)) or { [] }).str())
	println((opts(Id(6)) or { [] }).str())
	println(nested(Id(1))[0].str())
	println(by_list(Id(3))['k'].str())
	println(list(Id(1))[..1].str())
	println((list(Id(1))).str())
	println((unsafe { list(Id(1)) }).str())
	println(Holder[Id]{8}.all().str())
	println(list[Id](9).str())
	println(list(list(Id(1))).str())
	println(list(list(Id(1))[0]).str())
}
