enum Color {
	red
	blue
}

type Shade = Color

fn (v Shade) tag[T](x T) string {
	return if v == Color.blue { 'blue:${x}' } else { 'red:${x}' }
}

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Shade(Color.blue)
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
