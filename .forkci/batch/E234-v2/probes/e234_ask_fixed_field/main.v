struct Pair {
	pair [2]int
}

fn main() {
	items := {
		'a': Pair{
			pair: [1, 2]!
		}
	}
	for n in items['a'].pair {
		println(n)
	}
}
