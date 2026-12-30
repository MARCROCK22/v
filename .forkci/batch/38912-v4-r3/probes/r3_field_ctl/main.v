struct Box {
mut:
	m ?map[string]int
}

fn main() {
	mut b := Box{
		m: {
			'a': 1
		}
	}
	if b.m != none {
		b.m['a'] += 2
		b.m['a']++
		println(b.m['a'])
	}
}
