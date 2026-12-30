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

fn tname[T](x T) string {
	return T.name
}

fn (mut s Cnt) names() string {
	return '${tname(dump(s))} ${list([dump(s)])}'
}

fn main() {
	mut c := Cnt{
		n: 1
	}
	println(c.names())
}
