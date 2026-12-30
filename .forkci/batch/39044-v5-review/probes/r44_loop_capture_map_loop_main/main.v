fn main() {
	mut all := [{
		'a': 1
		'b': 2
	}]
	for mut a in all {
		f := fn [a] () int {
			mut t := 0
			for _, v in a {
				t += v
			}
			return t
		}
		println(f())
	}
}
