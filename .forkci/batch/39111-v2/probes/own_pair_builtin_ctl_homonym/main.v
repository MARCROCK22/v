import mid
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: mid.Pair[int, string]{ a: 3, b: 'a' }
	}
	println('${g.b.a} ${g.b.b}')
}
