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
		println(o.list)
		println('${o.list} ${o.m} ${o.x} ${o.name} ${o.inner.x}')
		println(o.m)
		println(o.name)
		println(o.x)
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
