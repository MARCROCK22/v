import mid
import other

fn main() {
	assert other.f() == 0
	g := mid.G[string]{
		b: mid.Pair[string, mid.Item]{ a: 'x', b: mid.Item{ id: 4 } }
	}
	println('${g.b.a} ${g.b.b.id}')
}
