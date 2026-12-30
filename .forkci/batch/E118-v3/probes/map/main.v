const inc = add_mut

fn add_mut(mut m map[string]int) {
	m['b'] = 2
}

fn main() {
	mut m := {
		'a': 1
	}
	inc(mut m)
	println(m)
}
