module main

struct S {
	m map[string]int = {
		'a'
	}
}

fn main() {
	println(S{}.m)
	println(S{
		m: {
			'a'
		}
	})
}
