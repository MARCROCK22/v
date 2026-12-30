enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn make() fn (int) string {
	v := Shade(Color.blue)
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
