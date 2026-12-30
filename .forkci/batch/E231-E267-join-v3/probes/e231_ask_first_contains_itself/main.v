fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Expr = Pair | int

struct Pair {
	left Expr
	text string = same('pair')
}

struct Outer {
	expr Expr = 1
}

fn main() {
	o := Outer{}
	println(o.expr is int)
}
