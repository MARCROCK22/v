fn kind[T](x T) string {
	_ = x
	return T.name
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
