module main

struct S {
mut:
	m shared map[string]int
}

fn main() {
	s := S{
		m: {
			'a'
		}
	}
	rlock s.m {
		println(s.m)
	}
}
