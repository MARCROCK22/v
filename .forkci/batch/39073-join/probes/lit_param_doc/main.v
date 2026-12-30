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

fn main() {
	f := fn (mut o ?Doc) {
		if o != none {
			println(o.list)
			println('${o.list} ${o.m}')
		}
	}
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
	f(mut o)
}
