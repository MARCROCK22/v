enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn run(v Shade) {
	f := v.tag[int]
	println(f(5))
}

fn main() {
	run(Shade(Color.blue))
}
