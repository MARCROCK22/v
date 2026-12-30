struct Two[A, B] {
	a A
	b B
}

fn (t Two[A, B]) names[U](_ U) string {
	return '${A.name},${B.name},${U.name}'
}

fn (t Two[A, B]) name() string {
	return '${A.name},${B.name}'
}

struct Outer[T] {
	Two[T, string]
}

struct Swap[A, B] {
	Two[B, A]
}

fn main() {
	o := Outer[int]{}
	println(o.names(true))
	println(o.names[f64](1.5))
	println(o.name())
	s := Swap[int, string]{}
	println(s.names(true))
	println(s.names[f64](1.5))
	println(s.name())
}
