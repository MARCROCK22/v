enum Color {
	red
	blue
}

type Any = Color | int

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	v := Any(Color.red)
	match v {
		Color {
			f := v.tag[int]
			println(f(5))
		}
		int {}
	}
}
