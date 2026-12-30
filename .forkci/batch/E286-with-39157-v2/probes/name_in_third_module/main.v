import mid
import other

fn main() {
	o := other.Box[string]{
		label: 'other'
	}
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	println('${o.label} ${g.b.v}')
}
