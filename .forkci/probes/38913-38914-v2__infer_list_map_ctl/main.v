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

fn par(mut a []int) {
	println(list([a]))
	println(vals({
				'k': a
			}))
}

fn main() {
	mut n := 1
	mut a := [1]
	f := fn [mut n, mut a] () {
		println(list([n]))
		println(list([n, 3]))
		println(list([a]))
		println(vals({
					'k': n
				}))
	}
	f()
	par(mut a)
}
