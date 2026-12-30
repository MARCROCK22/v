struct Vec[T] {
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn by_if[T](n int) []Vec[T] {
	return if n == 1 {
		[vec(1.5)]
	} else if n == 2 {
		[vec(2.5)]
	} else {
		[vec(3.5)]
	}
}

fn by_match[T](n int) []Vec[T] {
	return match n {
		1 { [vec(1.5)] }
		else { [vec(9.5)] }
	}
}

fn inside[T](n int) []Vec[T] {
	return [if n == 1 { vec(1.5) } else { vec(7.5) }, (vec(8.5)), unsafe { vec(6.5) }]
}

fn main() {
	println('${by_if[f32](1)[0].x} ${by_if[f32](2)[0].x} ${by_if[f32](3)[0].x}')
	println('${by_match[f32](1)[0].x} ${by_match[f32](2)[0].x}')
	i := inside[f32](1)
	println('${i[0].x} ${i[1].x} ${i[2].x}')
	println(inside[f32](2)[0].x)
}
