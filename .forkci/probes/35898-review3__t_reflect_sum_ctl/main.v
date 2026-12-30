import mid
import value

type Mine = bool | string

fn main() {
	g := mid.G[Mine]{}
	println('${g.size == int(sizeof(Mine))} ${g.name} ${g.tname}')
	println(mid.text(value.Value(1)))
}
