import mid
import value

type Value = bool | string

fn main() {
	g := mid.G[Value]{}
	println('${g.size == int(sizeof(Value))} ${g.name} ${g.tname}')
	println(mid.text(value.Value(1)))
}
