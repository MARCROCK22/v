type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (a Id) < (b Id) bool {
	return int(a) > int(b)
}

fn (a Id) + (b Id) Id {
	return Id(int(a) + int(b) + 100)
}

fn pair[T](x T, y T) []T {
	return [x, y]
}

fn list() []Id {
	return [Id(1), Id(2)]
}

fn maybe(ok bool) ?[]Id {
	if !ok {
		return none
	}
	return list()
}

fn show(name string, sum Id, less bool, sorted []Id) {
	println('${name} ${int(sum)} ${less} ${int(sorted[0])} ${int(sorted[1])}')
}

fn main() {
	mut a := [Id(1), Id(2)]
	sum_a, less_a := a[0] + a[1], a[0] < a[1]
	a.sort()
	show('literal', sum_a, less_a, a)
	mut b := list()
	sum_b, less_b := b[0] + b[1], b[0] < b[1]
	b.sort()
	show('call', sum_b, less_b, b)
	mut c := pair(Id(1), Id(2))
	sum_c, less_c := c[0] + c[1], c[0] < c[1]
	c.sort()
	show('generic', sum_c, less_c, c)
	mut d := maybe(true) or { []Id{} }
	sum_d, less_d := d[0] + d[1], d[0] < d[1]
	d.sort()
	show('or', sum_d, less_d, d)
	mut e := if a.len == 2 { list() } else { []Id{} }
	sum_e, less_e := e[0] + e[1], e[0] < e[1]
	e.sort()
	show('if', sum_e, less_e, e)
	mut f := match a.len {
		2 { list() }
		else { []Id{} }
	}
	sum_f, less_f := f[0] + f[1], f[0] < f[1]
	f.sort()
	show('match', sum_f, less_f, f)
}
