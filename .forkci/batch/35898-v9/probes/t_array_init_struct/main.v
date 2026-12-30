import mid
import value

struct Value {
	n int = 5
}

fn main() {
	g := mid.G[Value]{}
	println('${g.l.len} ${g.l[1].n}')
	println(mid.text(value.Value(1)))
}
