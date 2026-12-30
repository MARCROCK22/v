fn main() {
	mut all := [{
		'a': 1
		'b': 2
	}]
	for mut a in all {
		f := fn [a] () []string {
			return a.keys()
		}
		println(f())
	}
}
