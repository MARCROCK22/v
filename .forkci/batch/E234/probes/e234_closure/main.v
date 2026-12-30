fn main() {
	items := {
		'a': [4, 5, 6]!
	}
	sum := fn [items] () int {
		mut s := 0
		for n in items['a'] {
			s += n
		}
		return s
	}
	println(sum())
}
