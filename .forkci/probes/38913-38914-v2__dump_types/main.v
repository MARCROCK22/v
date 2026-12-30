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
	mut n := 1
	mut l := [1]
	for mut s in l {
		println(typeof(dump(s)).name)
		println(typeof(s).name)
	}
	f := fn [mut n] () {
		println(typeof(dump(n)).name)
	}
	f()
}
