fn main() {
	mut all := [{
		'a': 1
		'b': 2
	}]
	for mut a in all {
		f := fn [a] () bool {
			return 'a' in a
		}
		println(f())
	}
}
