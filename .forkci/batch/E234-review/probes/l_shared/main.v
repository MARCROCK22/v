fn main() {
	shared items := map[string][2]int{}
	lock items {
		items['a'] = [1, 2]!
	}
	rlock items {
		for n in items['a'] {
			println(n)
		}
	}
}
