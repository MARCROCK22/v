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
	mut n := ids()
	mut m := by()
	mut f := pair()
	change := fn [mut n, mut m, mut f] () {
		n << Id(3)
		m['x'] = Id(4)
		f[0] = Id(9)
		println(n.str().trim_left('&'))
		println(m.str().trim_left('&'))
		println(f.str().trim_left('&'))
		println('${n} ${m} ${f}')
	}
	change()
}
