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
	println(x0)
	x1 := nested(Id(1))
	println(x1)
	x2 := fixed(Id(1))
	println(x2)
	x3 := by(Id(3))
	println(x3)
	x4 := by_list(Id(3))
	println(x4)
	x5 := keyed(Id(4))
	println(x5)
	x6 := opt(Id(5))
	println(x6)
	x7 := opts(Id(6))
	println(x7)
	x8 := res(Id(7)) or { [] }
	println(x8)
	x9 := opts(Id(6)) or { [] }
	println(x9)
	x10 := nested(Id(1))[0]
	println(x10)
	x11 := by_list(Id(3))['k']
	println(x11)
	x12 := list(Id(1))[..1]
	println(x12)
	x13 := (list(Id(1)))
	println(x13)
	x14 := unsafe { list(Id(1)) }
	println(x14)
	x15 := Holder[Id]{8}.all()
	println(x15)
	x16 := list[Id](9)
	println(x16)
	x17 := list(list(Id(1)))
	println(x17)
	x18 := list(list(Id(1))[0])
	println(x18)
}
