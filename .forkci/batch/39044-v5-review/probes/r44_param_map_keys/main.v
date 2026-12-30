fn run(mut a map[string]int) {
	f := fn [a] () []string {
		return a.keys()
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
