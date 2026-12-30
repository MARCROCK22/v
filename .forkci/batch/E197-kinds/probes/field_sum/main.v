type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Any(1)
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
