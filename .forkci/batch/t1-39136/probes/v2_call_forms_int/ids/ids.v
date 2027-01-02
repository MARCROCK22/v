module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn next(n int) Id {
	return Id(n + 1)
}

fn maybe(n int) ?Id {
	return if n > 0 { ?Id(Id(n)) } else { none }
}

fn checked(n int) !Id {
	return Id(n)
}

fn two() (Id, int) {
	return Id(3), 4
}

fn (i Id) twice() Id {
	return Id(int(i) * 2)
}

pub fn show() {
	a := maybe(5) or { Id(1) }
	println(a)
	b := checked(6) or { return }
	println('${b}')
	c, d := two()
	println('${c} ${d}')
	e := next(1).twice()
	println(e)
	mut f := next(1)
	f = next(2)
	println(f)
	g := (next(8))
	println(g)
}
