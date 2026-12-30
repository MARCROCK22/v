// Only plain numbers are printed: a difference is another behavior, not another text.
type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (a Id) == (b Id) bool {
	return int(a) % 10 == int(b) % 10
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

fn show(name string, x []Id) {
	print(name)
	for i in x {
		print(' ${int(i)}')
	}
	println('')
}

fn main() {
	a := pair(Id(1), Id(2))
	println('generic ${a == [Id(11), Id(12)]} ${a.contains(Id(11))} ${Id(12) in a} ${a.index(Id(12))} ${int(a[0] + a[1])} ${a[0] < a[1]}')
	mut b := pair(Id(1), Id(2))
	b.sort()
	show('generic sort', b)
	b.sort(a < b)
	show('generic sort a < b', b)
	show('generic sorted', pair(Id(1), Id(2)).sorted())
	c := maybe(true) or { []Id{} }
	println('or ${c == [Id(11), Id(12)]} ${c.contains(Id(11))} ${Id(12) in c} ${c.index(Id(12))} ${int(c[0] + c[1])} ${c[0] < c[1]}')
	mut d := maybe(true) or { []Id{} }
	d.sort()
	show('or sort', d)
	f := if a.len == 2 { list() } else { []Id{} }
	println('if ${f == [Id(11), Id(12)]} ${f.contains(Id(11))} ${Id(12) in f} ${f.index(Id(12))} ${int(f[0] + f[1])}')
	mut g := match a.len {
		2 { list() }
		else { []Id{} }
	}
	g.sort()
	show('match sort', g)
	h := a.map(it + Id(1))
	show('map', h)
	println(a.filter(it == Id(11)).len)
}
