type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn ids() []Id {
	return [Id(1), Id(2)]
}

fn by() map[string]Id {
	return {
		'k': Id(3)
	}
}

fn pair() [2]Id {
	return [Id(4), Id(5)]!
}

fn main() {
	n := ids()
	m := by()
	p := &n
	q := &m
	println((*p).str())
	println((*q).str())
	println('${*p} ${*q}')
	println(*p)
}
