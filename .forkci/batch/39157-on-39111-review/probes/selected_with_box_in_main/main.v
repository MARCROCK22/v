import mid
import value

struct Box[T] {
	label T
}

fn main() {
	own := Box[string]{
		label: 'own'
	}
	g := mid.G{
		b: value.new(3)
	}
	println('${own.label} ${g.b.v}')
}
