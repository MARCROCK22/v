enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

fn run[T](x T) {
	v := Shade(Color.blue)
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
