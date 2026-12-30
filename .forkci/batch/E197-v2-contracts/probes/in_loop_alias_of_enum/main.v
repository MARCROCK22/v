enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn main() {
	mut fs := []fn (int) string{}
	for v in [Shade(Color.blue), Shade(Color.red)] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
