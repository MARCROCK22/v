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
	mut all := [Cnt{
			n: 1
		}, Cnt{
			n: 2
		}]
	for mut s in all {
		mut refs := []&Cnt{}
		refs << dump(s)
		mut last := &Cnt{}
		last = dump(s)
		h := Holder{
			c: dump(s)
		}
		println([refs[0].n, last.n, h.c.n, getx(dump(s))])
	}
}
