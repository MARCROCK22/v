fn kind[T](x T) string {
	_ = x
	return T.name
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
