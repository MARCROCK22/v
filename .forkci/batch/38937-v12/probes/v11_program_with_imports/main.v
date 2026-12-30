import m
import os
import strings

enum Kind {
	b
	a
}

fn main() {
	println(int(m.Box{}.v))
	println(os.join_path('a', 'b') + strings.repeat(`x`, 2))
	println(int(Kind.a))
}
