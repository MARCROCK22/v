struct Point {
	x int
	y int
}

struct Box {
	v fn (int) int = fn (n int) int {
		p := Point{ x: n, y: 7 }
		f := fn [p] () int {
			return p.x + p.y
		}
		return f()
	}
}

fn main() {
	b := Box{}
	println(b.v(4))
}
