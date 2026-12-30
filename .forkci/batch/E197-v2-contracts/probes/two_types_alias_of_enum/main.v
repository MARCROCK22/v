enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn main() {
	v := Shade(Color.blue)
	f := v.tag[int]
	g := v.tag[string]
	println(f(5))
	println(g('x'))
}
