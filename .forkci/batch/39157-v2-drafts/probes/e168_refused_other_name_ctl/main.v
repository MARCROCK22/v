import mid
import other as thing

fn main() {
	g := mid.G[int]{
		b: thing.Box[int]{
			v: 3
		}
	}
	println('${g.b.v} ${g.b.n}')
}
