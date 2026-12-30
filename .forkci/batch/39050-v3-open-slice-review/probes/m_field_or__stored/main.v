fn same[T](x T) T {
	return x
}

struct Hold {
	items []string
	name string
}

fn (h Hold) list() []string {
	return h.items
}

fn main() {
	h := Hold{
		items: ['a', 'b', 'c']
		name: 'hold'
	}
	x := same(h)
	println(x.items[7] or { 'none' })
}
