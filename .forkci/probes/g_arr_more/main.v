import other
import value { Real }

fn f[T]() {
	a := []Real{len: 2}
	println(a[1] is int)
	mut b := []Real{}
	b << Real(3)
	println(b[0] is int)
	c := [2]Real{}
	println(c[1] is int)
	d := [][]Real{len: 1, init: []Real{len: 2}}
	println(d[0][1] is int)
	mut e := []Real{}
	e = []Real{len: 1}
	println(e[0] is int)
	println([]Real{len: 1}[0] is int)
	x := Real{}
	println(x is int)
}

fn main() {
	_ = other.touch()
	f[int]()
}
