import mid
import value

type Value = bool | string

fn main() {
	g := mid.G[Value]{}
	println('${g.t is string}')
	println(mid.text(value.Value(1)))
}
