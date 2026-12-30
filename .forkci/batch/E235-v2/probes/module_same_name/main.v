import shop

struct Inner {
	text string = made('main')
}

fn made(value string) string {
	return value + '?'
}

fn main() {
	h := shop.Handler{}
	println(h.run(size: 5))
	println(made('mine'))
}
