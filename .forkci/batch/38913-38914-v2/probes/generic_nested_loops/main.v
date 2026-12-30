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

fn add_all[T](mut rows [][]T, by T) string {
	mut s := ''
	for i, mut row in rows {
		for j, mut x in row {
			x += by
			s += '${i}${j}${show(x)} '
		}
		s += show(row) + ' '
	}
	return s
}

fn main() {
	mut a := [[1, 2]]
	println(add_all(mut a, 5))
	println(a)
	mut b := [['a']]
	println(add_all(mut b, 'z'))
	println(b)
}
