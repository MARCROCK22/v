fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

struct Point {
	x int
}

fn (p Point) next() int {
	return p.x + 1
}

fn named(o ?Point) string {
	if o == none {
		return 'none'
	}
	return '${o.x + 1} ${o.next()}'
}

fn main() {
	lit := fn (o ?Point) string {
		if o == none {
			return 'none'
		}
		return '${o.x + 1} ${o.next()}'
	}
	println(named(Point{
				x: 3
			}))
	println(named(none))
	println(lit(Point{
				x: 3
			}))
	println(lit(none))
}
