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

fn find(mut l []Cnt) &Cnt {
	for mut s in l {
		if s.n == 2 {
			return dump(s)
		}
	}
	return &Cnt{}
}

fn main() {
	mut all := [Cnt{
			n: 1
		}, Cnt{
			n: 2
		}]
	println(find(mut all).n)
}
