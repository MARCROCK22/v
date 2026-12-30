type Meter = f32
type Count = u16

struct Vec[T] {
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn listed[T]() []Vec[T] {
	return [vec(2)]
}

fn main() {
	println(f32(listed[Meter]()[0].x))
	println(u16(listed[Count]()[0].x))
}
