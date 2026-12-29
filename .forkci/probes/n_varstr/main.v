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
	println(x0.str())
	x1 := nested()
	println(x1.str())
	x2 := fixed()
	println(x2.str())
	x3 := by()
	println(x3.str())
	x4 := by_list()
	println(x4.str())
	x5 := keyed()
	println(x5.str())
	x6 := res() or { [] }
	println(x6.str())
	x7 := opts() or { [] }
	println(x7.str())
	x8 := ptr()
	println(x8.str())
	x9 := nested()[0]
	println(x9.str())
	x10 := by_list()['k']
	println(x10.str())
	x11 := list()[..1]
	println(x11.str())
	x12 := (list())
	println(x12.str())
	x13 := unsafe { list() }
	println(x13.str())
	x14 := if yes { list() } else { nested()[0] }
	println(x14.str())
}
