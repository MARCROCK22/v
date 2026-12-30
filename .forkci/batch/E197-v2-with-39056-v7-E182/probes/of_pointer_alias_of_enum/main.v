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
	p := &v
	f := p.tag[int]
	println(f(5))
}
