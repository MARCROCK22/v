fn main() {
	mut all := [{
		'a': 1
		'b': 2
	}]
	for mut a in all {
		f := fn [a] () int {
			for k, v in a {
				println('${k} ${v}')
			}
			return a.len
		}
		println(f())
	}
}
