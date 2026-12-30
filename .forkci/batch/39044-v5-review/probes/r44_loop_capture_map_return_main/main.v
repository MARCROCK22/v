fn main() {
	mut all := [{
		'a': 1
		'b': 2
	}]
	for mut a in all {
		f := fn [a] () map[string]int {
			return a
		}
		println(f())
	}
}
