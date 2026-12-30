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

fn run(mut c Cnt, mut l []int, mut m map[string]int) {
	println(dump(c).n)
	println(dump(l).len)
	println(dump(m)['a'])
	k := dump(l)
	println(k)
	println(dump(c) == Cnt{
		n: 4
	})
}

fn main() {
	mut c := Cnt{
		n: 4
	}
	mut l := [1, 2]
	mut m := {
		'a': 3
	}
	run(mut c, mut l, mut m)
}
