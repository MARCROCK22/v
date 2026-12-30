struct Box {
	items map[string][2]int
}

fn main() {
	b := Box{
		items: {
			'a': [1, 2]!
		}
	}
	for n in b.items['a'] {
		println(n)
	}
}
