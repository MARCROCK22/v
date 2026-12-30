@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Perm.read
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
