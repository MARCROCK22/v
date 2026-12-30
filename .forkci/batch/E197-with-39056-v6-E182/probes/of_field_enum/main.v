enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

struct Outer {
	v Color
}

fn main() {
	o := Outer{
		v: Color.blue
	}
	f := o.v.tag[int]
	println(f(5))
}
