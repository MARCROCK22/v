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
	x0 := list(Id(1))
	println(x0.str())
	x1 := nested(Id(1))
	println(x1.str())
	x2 := fixed(Id(1))
	println(x2.str())
	x3 := by(Id(3))
	println(x3.str())
	x4 := by_list(Id(3))
	println(x4.str())
	x5 := keyed(Id(4))
	println(x5.str())
	x6 := res(Id(7)) or { [] }
	println(x6.str())
	x7 := opts(Id(6)) or { [] }
	println(x7.str())
	x8 := nested(Id(1))[0]
	println(x8.str())
	x9 := by_list(Id(3))['k']
	println(x9.str())
	x10 := list(Id(1))[..1]
	println(x10.str())
	x11 := (list(Id(1)))
	println(x11.str())
	x12 := unsafe { list(Id(1)) }
	println(x12.str())
	x13 := Holder[Id]{8}.all()
	println(x13.str())
	x14 := list[Id](9)
	println(x14.str())
	x15 := list(list(Id(1)))
	println(x15.str())
	x16 := list(list(Id(1))[0])
	println(x16.str())
}
