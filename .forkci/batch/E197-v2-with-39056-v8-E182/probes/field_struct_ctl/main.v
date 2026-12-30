struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Host{3}
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
