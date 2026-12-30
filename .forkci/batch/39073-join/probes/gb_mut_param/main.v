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
	mut:
	x int
}

fn touch[T](mut v T) {
	println('touch ' + T.name)
}

fn run[T](mut o ?T) {
	if o != none {
		println(kind(o))
		touch(mut o)
	}
	if o == none {
		return
	}
	println(kind(o))
}

fn plain(mut o ?Point) {
	if o != none {
		println(kind(o))
		touch(mut o)
	}
	if o == none {
		return
	}
	println(kind(o))
}

fn main() {
	mut a := ?Point(Point{
			x: 1
		})
	run(mut a)
	plain(mut a)
}
