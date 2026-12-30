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
		println(name(dump(s)))
		println(two(dump(s), 3))
		println(two(3, dump(s)))
	}
	mut n := 1
	mut a := [1]
	f := fn [mut n, mut a] () {
		println(name(dump(n)))
		println(name(dump(a)))
		println(two(dump(n), 3))
	}
	f()
}
