fn find(items map[string][3]int) int {
	for n in items['a'] {
		if n > 4 {
			return n
		}
	}
	return 0
}

fn main() {
	items := {
		'a': [4, 5, 6]!
	}
	println(find(items))
}
