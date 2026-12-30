import mid
import other

fn main() {
	g := mid.G{
		b: other.Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
