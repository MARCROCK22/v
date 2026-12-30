fn main() {
	mut all := [{
		'a': 1
		'b': 2
	}]
	for mut a in all {
		f := fn [a] () int {
			return a['b']
		}
		println(f())
	}
}
