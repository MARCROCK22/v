enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Color.blue
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
