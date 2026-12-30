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

struct Conf {
mut:
	a int
	b string
	l []int
	c Cnt
}

fn walk[T](mut c T) {
	$for f in T.fields {
		v := c.$(f.name)
		println('${f.name} ${show(v)} ${show(c.$(f.name))}')
		$if f.is_array {
			for mut x in c.$(f.name) {
				x++
				println(show(x))
			}
		}
	}
}

fn main() {
	mut c := Conf{
		l: [1]
	}
	walk(mut c)
	println(c.l)
	mut all := [c]
	for mut x in all {
		walk(mut x)
	}
	println(all[0].l)
}
