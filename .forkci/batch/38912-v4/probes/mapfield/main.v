struct Box {
	mut:
	m ?map[string]int
}

fn (mut b Box) add() {
	if b.m != none {
		b.m['a'] += 2
		b.m['a']++
		println(b.m['a'])
	}
}

fn main() {
	mut b := Box{
		m: {
			'a': 1
		}
	}
	b.add()
	if b.m != none {
		b.m['a'] += 1
	}
	mut c := Box{
		m: {
			'a': 1
		}
	}
	f := fn [mut c] () {
		if c.m != none {
			c.m['a'] += 2
			c.m['a']++
			println(c.m['a'])
		}
	}
	f()
	mut all := [Box{
			m: {
				'a': 1
			}
		}]
	for mut x in all {
		if x.m != none {
			x.m['a'] += 5
			println(x.m['a'])
		}
	}
}
