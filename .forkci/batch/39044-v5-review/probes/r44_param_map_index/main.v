fn run(mut a map[string]int) {
	f := fn [a] () int {
		return a['b']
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
