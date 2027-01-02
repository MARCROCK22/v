module ids

pub struct Id {
pub mut:
	n int
}

pub fn (i Id) str() string {
	return 'ids(${i.n})'
}

fn new(n int) Id {
	return Id{n}
}

fn text(x Id) string {
	return '${x} ${x.n}'
}

fn change(mut x Id) {
	x.n = 9
	println(x)
}

fn (x Id) next() Id {
	return Id{x.n + 1}
}

fn maybe() ?Id {
	return new(5)
}

pub fn show() {
	println(text(new(7)))
	mut x := new(8)
	change(mut x)
	println('${x}')
	y := x.next()
	println(y)
	z := match y.n {
		10 { new(1) }
		else { new(2) }
	}
	println(z)
	if w := maybe() {
		println('${w}')
	}
	v := maybe() or { new(3) }
	println(v)
	f := fn (q Id) string {
		return '${q}'
	}
	println(f(new(4)))
}
