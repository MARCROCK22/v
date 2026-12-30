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


struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn glist[T](x T) []T {
	return [x, x]
}


fn main() {
	x := list()
	dump(x)
	dump(list())
	dump(glist(Id(1)))
	dump(by())
	m := by()
	dump(m)
	dump(opt())
}
