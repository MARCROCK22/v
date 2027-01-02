module ids

pub struct Point {
pub:
	x int
}

pub type Id = Point

pub fn (i Id) str() string {
	return 'point ${i.x}'
}

pub fn show() {
	x := Id{
		x: 7
	}
	println(x)
	println('${x}')
}
