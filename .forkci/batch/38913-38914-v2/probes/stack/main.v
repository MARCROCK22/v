struct Cnt {
mut:
	n int
}

struct Holder {
	c &Cnt
}

interface Named {
	get() int
}

fn (c Cnt) get() int {
	return c.n
}

fn (mut c Cnt) inc() {
	c.n++
}

fn show[T](x T) string {
	return T.name
}

fn keep[T](x &T) &T {
	return unsafe { x }
}

fn name_ref[T](_ &T) string {
	return T.name
}

fn read(n Named) int {
	return n.get()
}

struct Stack[T] {
mut:
	items []T
}

fn (mut s Stack[T]) push(x T) {
	s.items << x
}

fn (mut s Stack[T]) twice(x T) string {
	s.push(x)
	s.push(dump(x))
	return show(s.items) + show(s)
}

fn main() {
	mut all := [Stack[int]{}]
	for mut s in all {
		println(s.twice(3))
	}
	println(all[0].items)
}
