enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn main() {
	mut v := Shade(Color.blue)
	f := v.tag[int]
	v = Shade(Color.red)
	println(f(5))
	println(v.tag[int](5))
}
