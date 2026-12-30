fn run(mut a map[string]int) {
	f := fn [a] () bool {
		return 'a' in a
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
