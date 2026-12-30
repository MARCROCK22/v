fn main() {
	mut maps := [{
		'a': 1
		'b': 2
	}]
	for mut m in maps {
		f := fn [m] () int {
			mut t := 0
			for _, v in m {
				t += v
			}
			return t
		}
		println(f())
	}
}
