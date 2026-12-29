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

fn plain() []Id {
	return [Id(1)]
}

fn plain_opts() ?[]Id {
	return [Id(1)]
}

fn name[T](_ T) string {
	return T.name
}

fn main() {
	a := plain()
	println(name(a) + ' ' + typeof(a).name)
	b := list(Id(1))
	println(name(b) + ' ' + typeof(b).name)
	c := by(Id(1))
	println(name(c) + ' ' + typeof(c).name)
	d := opts(Id(1)) or { [] }
	println(name(d) + ' ' + typeof(d).name)
	e := plain_opts() or { [] }
	println(name(e) + ' ' + typeof(e).name)
	println(name(plain()) + ' ' + name(list(Id(1))))
}
