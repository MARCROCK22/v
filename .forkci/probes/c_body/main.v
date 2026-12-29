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

fn show[T](x T) {
	println(list(x))
	println('${list(x)}')
	println(list(x).str())
	y := list(x)
	println(y)
	println('${by_list(x)}')
	println(opts(x) or { [] })
	println(y.filter(true))
	println(list[T](x))
	println(Holder[T]{x}.all())
	z := [x]
	println(z)
	println([x])
}

fn main() {
	show(Id(1))
}
