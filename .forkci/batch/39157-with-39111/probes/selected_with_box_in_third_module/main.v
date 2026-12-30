import mid
import value
import other

fn main() {
	o := other.Box[string]{
		label: 'other'
	}
	g := mid.G{
		b: value.new(3)
	}
	println('${o.label} ${g.b.v}')
}
