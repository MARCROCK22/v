interface Named {
	name string
}

struct User {
	name string
}

fn (v Named) tag[T](x T) string {
	return '${v.name}:${x}'
}

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Named(User{'u'})
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
