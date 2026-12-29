type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list() []Id {
	return [Id(1), Id(2)]
}

fn nested() [][]Id {
	return [[Id(1)], [Id(2)]]
}

fn fixed() [2]Id {
	return [Id(1), Id(2)]!
}

fn by() map[string]Id {
	return {
		'k': Id(3)
	}
}

fn by_list() map[string][]Id {
	return {
		'k': [Id(3)]
	}
}

fn keyed() map[Id]string {
	return {
		Id(4): 'v'
	}
}

fn opt() ?Id {
	return Id(5)
}

fn opts() ?[]Id {
	return [Id(6)]
}

fn no_opts() ?[]Id {
	return none
}

fn res() ![]Id {
	return [Id(7)]
}

fn ptr() &[]Id {
	return &[Id(8)]
}

fn main() {
	yes := true
	println(yes)
	x0 := list()
	println(x0)
	x1 := nested()
	println(x1)
	x2 := fixed()
	println(x2)
	x3 := by()
	println(x3)
	x4 := by_list()
	println(x4)
	x5 := keyed()
	println(x5)
	x6 := opt()
	println(x6)
	x7 := opts()
	println(x7)
	x8 := no_opts()
	println(x8)
	x9 := res() or { [] }
	println(x9)
	x10 := opts() or { [] }
	println(x10)
	x11 := ptr()
	println(x11)
	x12 := nested()[0]
	println(x12)
	x13 := by_list()['k']
	println(x13)
	x14 := list()[..1]
	println(x14)
	x15 := (list())
	println(x15)
	x16 := unsafe { list() }
	println(x16)
	x17 := if yes { list() } else { nested()[0] }
	println(x17)
}
