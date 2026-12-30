import mid
import value

fn main() {
	g := mid.G[int, string]{
		a: value.Box[int]{
			v: 3
		}
		b: value.Box[string]{
			v: 'a'
		}
	}
	println('${g.a.v} ${g.b.v}')
}
