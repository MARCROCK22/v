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

fn opt(x ?&Cnt) int {
	c := x or { return -1 }
	return c.n
}

fn main() {
	mut all := [Cnt{
			n: 1
		}, Cnt{
			n: 2
		}]
	for mut s in all {
		println(opt(dump(s)))
	}
}
