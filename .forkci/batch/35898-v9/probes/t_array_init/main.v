import mid
import value

type Value = bool | string

fn main() {
	g := mid.G[Value]{}
	println('${g.l.len} ${g.l[1] is bool}')
	println(mid.text(value.Value(1)))
}
