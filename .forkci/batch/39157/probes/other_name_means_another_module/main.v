import mid
import other as value

fn main() {
	g := mid.G{
		b: value.Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
