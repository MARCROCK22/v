import mid
import other as thing

fn main() {
	g := mid.G[int]{
		b: mid.box(3)
	}
	println('${g.b.v} ${g.b.n} ${thing.count()}')
}
