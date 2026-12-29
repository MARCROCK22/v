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
	println(list())
	println(nested())
	println(fixed())
	println(by())
	println(by_list())
	println(keyed())
	println(opt())
	println(opts())
	println(no_opts())
	println(res() or { [] })
	println(opts() or { [] })
	println(ptr())
	println(nested()[0])
	println(by_list()['k'])
	println(list()[..1])
	println((list()))
	println(unsafe { list() })
	println(if yes { list() } else { nested()[0] })
}
