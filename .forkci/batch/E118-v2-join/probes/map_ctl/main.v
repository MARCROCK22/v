fn add_mut(mut m map[string]int) {
	m['b'] = 2
}

fn main() {
	inc := add_mut
	mut m := {
		'a': 1
	}
	inc(mut m)
	println(m)
}
