fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn same[T](a T, b T) string {
	return T.name
}

fn opt[T](x ?T) string {
	return T.name
}

fn first[T](a []T) string {
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
}

struct Point {
	x int
}

fn run[T](o ?T) {
	if o != none {
		println(kind(o))
		println(o.x)
	}
}

fn plain(o ?&Point) {
	if o != none {
		println(kind(o))
		println(o.x)
	}
}

fn main() {
	run(?&Point(&Point{
				x: 1
			}))
	plain(?&Point(&Point{
				x: 1
			}))
}
