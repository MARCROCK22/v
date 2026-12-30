struct Vec[T] {
	x T
	y T
}

fn (v Vec[T]) plus(x T, y T) Vec[T] {
	return Vec[T]{v.x + x, v.y + y}
}

struct Maker {
	n int
}

fn (m Maker) vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn made[T](m Maker) []Vec[T] {
	return [m.vec(1.0, 2.5)]
}

fn moved[T](v Vec[T]) []Vec[T] {
	return [v.plus(1.0, 0.5), v.plus(1, 1).plus(1, 1)]
}

fn main() {
	m := Maker{1}
	println('${made[f32](m)[0].x} ${made[f32](m)[0].y}')
	r := moved(Vec[f32]{1.5, 2.5})
	println('${r[0].x} ${r[0].y} ${r[1].x} ${r[1].y}')
}
