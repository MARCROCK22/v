module other

pub struct Point {
pub:
	y int
}

@[description: 'other']
pub fn (p Point) add(fourth int) int {
	return p.y + fourth
}
