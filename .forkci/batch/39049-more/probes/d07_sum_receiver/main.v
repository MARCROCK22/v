type Num = int | string

fn text(n Num) string {
	return match n {
		int { n.str() }
		string { n }
	}
}

fn (a Num) == (b Num) bool {
	return text(a) == text(b)
}

struct App {
	v Num
	a []Num
}

fn same[T](a T, b T) bool {
	return a == b
}

fn main() {
	// USED: _ = Num(1) == Num(2)
	x, y := App{Num(2), [Num(3)]}, App{Num('2'), [Num('3')]}
	$for f in App.fields {
		r0 := x.$(f.name) == y.$(f.name)
		println('${f.name} ${r0}')
	}
	println(same(x.v, y.v))
	println(x == y)
}
