type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Id(3)
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
