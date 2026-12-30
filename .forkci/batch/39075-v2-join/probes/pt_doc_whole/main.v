struct Inner {
	mut:
	x int
}

struct Doc {
	mut:
	x int
	list []int
	inner Inner
	m map[string]int
	name string
}

fn show(mut o ?Doc) {
	if o != none {
		a := '${o}'
		b := o.str()
		println(a == b)
		println(a.contains('list: [1, 2]'))
		println(a.starts_with('Doc{'))
	}
}

fn main() {
	mut o := ?Doc(Doc{
			x: 1
			list: [1, 2]
			inner: Inner{
				x: 4
			}
			m: {
				'a': 1
			}
			name: 'n'
		})
	show(mut o)
}
