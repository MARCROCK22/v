fn show[T](x T) string {
	return T.name
}

struct Conf {
mut:
	a int
	b string
	l []int
}

fn walk[T](mut c T) {
	$for f in T.fields {
		v := c.$(f.name)
		println(f.name + ' ' + show(v) + ' ' + show(dump(v)) + ' ' + show(c.$(f.name)))
		$if f.is_array {
			for mut x in c.$(f.name) {
				x++
				println(show(x) + ' ' + show(dump(x)))
			}
		}
	}
}

fn main() {
	mut all := [Conf{
		l: [1]
	}]
	for mut x in all {
		walk(mut x)
	}
	println(all[0].l)
}
