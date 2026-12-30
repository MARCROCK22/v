import mid
import value

struct Own[T] {
	label T
}

fn main() {
	own := Own[string]{
		label: 'own'
	}
	g := mid.G[int]{
		b: value.new(3)
	}
	println('${own.label} ${g.b.v}')
}
