module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn next(n int) Id {
	return Id(n + 1)
}

fn list() []Id {
	return [Id(7), Id(8)]
}

fn text(xs []Id) {
	for x in xs {
		println(x)
	}
	y := xs[0]
	println(y)
	println(xs.first())
}

pub fn show() {
	for x in list() {
		println('${x}')
	}
	text([Id(1), Id(2)])
	m := {
		'k': Id(3)
	}
	for k, v in m {
		println('${k} ${v}')
	}
	w := m['k']
	println(w)
}
