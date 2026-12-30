struct Cnt {
	mut:
	n int
}

struct Holder {
	c &Cnt
}

fn getx(c &Cnt) int {
	return c.n
}

fn name[T](x T) string {
	return '${T.name}:${x}'.all_before('{')
}

fn list[T](x []T) string {
	return '${T.name} ${x.len}'
}

fn vals[T](x map[string]T) string {
	return '${T.name} ${x.len}'
}

fn two[T](x T, y T) string {
	return T.name
}

struct Gen[T] {
	v T
}


fn main() {
	mut l := [1]
	for mut s in l {
		println(name(s))
		println(two(s, 3))
		println(two(3, s))
	}
	mut n := 1
	mut a := [1]
	f := fn [mut n, mut a] () {
		println(name(n))
		println(name(a))
		println(two(n, 3))
	}
	f()
}
