type Any = map[string][2]int | int

fn main() {
	any := Any({
		'a': [1, 2]!
	})
	if any is map[string][2]int {
		for n in any['a'] {
			println(n)
		}
	}
}
