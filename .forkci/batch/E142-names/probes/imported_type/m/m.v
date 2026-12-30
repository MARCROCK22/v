module m

pub struct Point {
pub:
	x int
	y int
}

pub struct Box {
pub:
	v fn (int) int = fn (n int) int {
		p := Point{ x: n, y: 7 }
		f := fn [p] () int {
			return p.x + p.y
		}
		return f()
	}
}
