import one
import two { Real }

fn f[T](_ T) string {
	a := []Real{len: 2}
	mut b := []Real{}
	b << Real{}
	b << Real('x')
	c := [2]Real{}
	d := [][]Real{len: 1, init: []Real{len: 1}}
	return '${a[1] is int} ${b[0] is int} ${b[1] is string} ${c[1] is int} ${d[0][0] is int}'
}

fn main() {
	println(one.Real(1) is int)
	println(f(1))
	println(f('a'))
}
