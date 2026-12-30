import mid
import other as value

fn main() {
	o := value.Box[string]{
		label: 'other'
	}
	g := mid.G{
		b: mid.one()
	}
	println('${o.label} ${g.b.v}')
}
