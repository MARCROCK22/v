enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Shade(Color.blue)
	use(v.tag[int])
}
