struct Point {
	x int
}

interface Named {
	name() string
}

fn (p Point) name() string {
	return 'p${p.x}'
}

fn on_interface(mut n Named) {
	f := fn [n] () string {
		return n.name() + '!'
	}
	println(f())
}

fn main() {
	mut n := Named(Point{1})
	on_interface(mut n)
}
