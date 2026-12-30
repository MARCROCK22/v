struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Pair = [2]Vec

fn main() {
	mut a := Pair([Vec{1}, Vec{2}]!)
	a[1] += Vec{10}
	println(a[1].x)
}
