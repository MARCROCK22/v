fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

struct P {
	n int
	s string
}

fn (p P) show() string {
	return 'P${p.n}'
}

struct Box[T] {
	item T
}

interface Shown {
	show() string
}

enum Color {
	red
	green
}

type Id = int
type Sum = int | string

fn some[U](v U, ok bool) ?U {
	return if ok { v } else { none }
}

fn call_it(f fn (int) string) string {
	return f(3)
}

fn double(n int) int {
	return n * 2
}

fn run[T](x T) {
	xs0 := [x, x]
	p0 := P{1, 'z'}
	println(xs0.len + p0.n)
	w, v := true, match xs0.len {
		2 { u8(9) }
		else { u8(1) }
	}
	println(name_of(v))
	println(v)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
