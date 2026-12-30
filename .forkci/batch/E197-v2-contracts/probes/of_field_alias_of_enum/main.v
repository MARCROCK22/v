enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

struct Outer {
	v Shade
}

fn main() {
	o := Outer{
		v: Shade(Color.blue)
	}
	f := o.v.tag[int]
	println(f(5))
}
