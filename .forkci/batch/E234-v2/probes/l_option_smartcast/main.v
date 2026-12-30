struct Box {
	items ?map[string][2]int
}

fn main() {
	b := Box{
		items: {
			'a': [1, 2]!
		}
	}
	if b.items != none {
		for n in b.items['a'] {
			println(n)
		}
	}
}
