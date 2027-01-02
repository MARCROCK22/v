import other

type Inner = []Outer

struct Outer {
	n int
}

type Cell = []other.Row

type Rows = []Cell

fn main() {
	x := Inner([Outer{3}])
	println(x.len)
	println(other.outer().len)
	c := Cell([other.row()])
	println(c[0][0].n)
	r := Rows([c, c])
	println(r.len)
}
