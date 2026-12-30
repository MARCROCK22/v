import mid
import other

fn main() {
	assert other.f() == 0
	g := mid.G[int]{
		b: mid.Pair[int, []mid.Item]{ a: 3, b: [mid.Item{ id: 4 }] }
	}
	println('${g.b.a} ${g.b.b[0].id}')
}
