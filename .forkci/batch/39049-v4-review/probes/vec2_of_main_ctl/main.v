import math.vec

struct Pair[T] {
	x T
	y T
}

fn main() {
	a := vec.vec2[f64](3, 4)
	b := vec.vec2[f64](1, 0)
	c := a.add(b)
	d := a.perpendicular(b)
	println('${c.x} ${c.y} ${d.x} ${d.y}')
	e := a.sub(b).mul(b)
	println('${e.x} ${e.y}')
	println(Pair[int]{1, 2} == Pair[int]{1, 3})
}
