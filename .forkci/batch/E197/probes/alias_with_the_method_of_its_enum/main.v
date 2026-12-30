enum Color {
	red
	blue
}

fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

type Shade = Color

fn main() {
	s := Shade(Color.blue)
	f := s.tag[int]
	println(f(5))
}
