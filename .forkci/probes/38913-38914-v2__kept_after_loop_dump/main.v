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
	mut refs := []&Cnt{}
	for mut s in all {
		refs << dump(s)
	}
	all[0].n = 5
	println(refs[0].n)
}
