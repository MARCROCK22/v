enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn main() {
	vs := [Shade(Color.red), Shade(Color.blue)]
	f := vs[1].tag[int]
	println(f(5))
}
