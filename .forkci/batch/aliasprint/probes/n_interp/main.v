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
	println('0 ${list()}')
	println('1 ${nested()}')
	println('2 ${fixed()}')
	println('3 ${by()}')
	println('4 ${by_list()}')
	println('5 ${keyed()}')
	println('6 ${opt()}')
	println('7 ${opts()}')
	println('8 ${no_opts()}')
	println('9 ${res() or { [] }}')
	println('10 ${opts() or { [] }}')
	println('11 ${ptr()}')
	println('12 ${nested()[0]}')
	println('13 ${by_list()['k']}')
	println('14 ${list()[..1]}')
	println('15 ${(list())}')
	println('16 ${unsafe { list() }}')
	println('17 ${if yes { list() } else { nested()[0] }}')
}
