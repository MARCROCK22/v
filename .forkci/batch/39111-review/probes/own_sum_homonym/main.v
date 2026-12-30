import mid
import labels

fn main() {
	g := mid.G[int]{
		b: 'text'
	}
	x := if g.b is string { g.b } else { 'no' }
	println(x)
	println(labels.one())
}
