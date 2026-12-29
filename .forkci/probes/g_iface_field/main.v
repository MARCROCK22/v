module main

struct T {
	x int
}

struct S {
	b T
}

fn main() {
	println(S{
		b: {
			1
		}
	})
}
