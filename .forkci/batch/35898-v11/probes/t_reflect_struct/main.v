import mid
import value

struct Value {
	n int = 5
}

fn main() {
	g := mid.G[Value]{}
	println('${g.size == int(sizeof(Value))} ${g.name} ${g.tname}')
	println(mid.text(value.Value(1)))
}
