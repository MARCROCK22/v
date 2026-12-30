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

fn total(x ...int) int {
	mut t := 0
	for v in x {
		t += v
	}
	return t
}

fn gtotal[T](x ...T) string {
	return '${T.name} ${x.len}'
}

fn main() {
	mut l := [1, 2]
	for mut s in l {
		println(total(dump(s), dump(s)))
		println(gtotal(dump(s), 5))
	}
}
