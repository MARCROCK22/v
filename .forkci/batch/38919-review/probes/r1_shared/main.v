module main

struct S {
mut:
	n int
}

fn main() {
	shared s := S{}
	lock s {
		(s).n = 3
		(s).n++
	}
	v := rlock s {
		(s).n
	}
	println(v)
}
