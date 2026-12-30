import units

type Degree = string

fn main() {
	x := Degree('a'.repeat(3))
	y := Degree('b'.repeat(3))
	for _ in 0 .. 3 {
		println(units.joined(x, y))
	}
	println(x)
	println(units.joined(x, x))
}
