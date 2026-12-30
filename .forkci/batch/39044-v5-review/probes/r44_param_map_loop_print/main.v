fn run(mut a map[string]int) {
	f := fn [a] () int {
		for k, v in a {
			println('${k} ${v}')
		}
		return a.len
	}
	println(f())
}

fn main() {
	mut a := {
		'a': 1
		'b': 2
	}
	run(mut a)
}
