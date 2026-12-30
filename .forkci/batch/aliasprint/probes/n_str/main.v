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
	println(list().str())
	println(nested().str())
	println(fixed().str())
	println(by().str())
	println(by_list().str())
	println(keyed().str())
	println((res() or { [] }).str())
	println((opts() or { [] }).str())
	println(ptr().str())
	println(nested()[0].str())
	println(by_list()['k'].str())
	println(list()[..1].str())
	println((list()).str())
	println((unsafe { list() }).str())
	println((if yes { list() } else { nested()[0] }).str())
}
