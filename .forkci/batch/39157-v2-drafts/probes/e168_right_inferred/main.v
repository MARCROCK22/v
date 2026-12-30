import mid
import other as value

fn main() {
	g := mid.G{
		b: mid.box(3)
	}
	println('${g.b.v} ${g.b.n} ${value.count()}')
}
