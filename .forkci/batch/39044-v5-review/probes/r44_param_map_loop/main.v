fn run(mut a map[string]int) {
	f := fn [a] () int {
		mut t := 0
		for _, v in a {
			t += v
		}
		return t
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
