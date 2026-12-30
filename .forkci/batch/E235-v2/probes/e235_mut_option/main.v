@[params]
struct Options {
	text string = 'options'
	size int    = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Handler {
	set fn (mut ?int, Options) = put
}

fn put(mut v ?int, o Options) {
	v = o.size
}

fn main() {
	h := Handler{}
	mut v := ?int(1)
	h.set(mut v)
	println(v or { 0 })
}
