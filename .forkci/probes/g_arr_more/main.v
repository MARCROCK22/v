import other
import value { Real }

fn count(xs []Real) int {
	mut n := 0
	for x in xs {
		if x is int { n++ }
	}
	return n
}

fn make[T]() []Real {
	return [Real(1), Real{}]
}

fn f[T]() {
	a := []Real{len: 2, init: Real{}}
	println(a[1] is int)
	mut b := []Real{}
	b << Real(3)
	println(b[0] is int)
	c := [2]Real{init: Real{}}
	println(c[1] is int)
	d := [][]Real{len: 1, init: []Real{len: 2, init: Real{}}}
	println(d[0][1] is int)
	mut e := []Real{}
	e = []Real{len: 1, init: Real{}}
	println(e[0] is int)
	println([]Real{len: 1, init: Real{}}[0] is int)
	println(count([]Real{len: 3, init: Real{}}))
	println(make[int]()[1] is int)
	mut m := map[string][]Real{}
	m['a'] << Real{}
	println(m['a'][0] is int)
	for x in []Real{len: 1, init: Real(4)} {
		println(x is int)
	}
}

fn main() {
	_ = other.touch()
	f[int]()
}
