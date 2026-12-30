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

fn main() {
	shared all := [1, 2]
	lock all {
		for mut x in all {
			x++
			println(show(x) + ' ' + show(dump(x)))
		}
	}
	rlock all {
		println(all)
	}
	shared c := Cnt{
		n: 2
	}
	lock c {
		println(dump(c).n)
		c.n++
	}
}
