enum Color {
	red
	green
}

struct Item {
	n    int
	name string
}

type Value = int | string
type Id = int
type Names = []string

fn show[T](x T) {
	a := $zero(Item)
	println('${a.n} "${a.name}"')
	b := $zero(Color)
	println(b)
	c := $zero(Value)
	println(c is int)
	d := $zero(Id)
	println(int(d))
	mut e := $zero(Names)
	e << 'x'
	println(e.len)
	f := $zero(int)
	println(f + 1)
	g := $zero(f64)
	println(g + 0.5)
	h := $zero(string)
	println(h.len)
	i := $zero(bool)
	println(!i)
	println(x)
}

fn main() {
	show('t')
	show(7)
}
