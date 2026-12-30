import units

type MyDegree = string

fn main() {
	x := MyDegree('a'.repeat(3))
	y := MyDegree('b'.repeat(3))
	for _ in 0 .. 3 {
		println(units.joined(x, y))
	}
	println(x)
	println(units.joined(x, x))
}
