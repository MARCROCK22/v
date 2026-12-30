fn run(mut m map[string]int) {
	f := fn [m] () int {
		mut t := 0
		for _, v in m {
			t += *v
		}
		return t + m.len + m['a']
	}
	println(f())
}

fn main() {
	mut m := {
		'a': 1
		'b': 2
	}
	run(mut m)
}
