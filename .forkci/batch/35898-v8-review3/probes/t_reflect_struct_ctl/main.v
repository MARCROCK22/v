import mid
import value

struct Mine {
	n int = 5
}

fn main() {
	g := mid.G[Mine]{}
	println('${g.size == int(sizeof(Mine))} ${g.name} ${g.tname}')
	println(mid.text(value.Value(1)))
}
