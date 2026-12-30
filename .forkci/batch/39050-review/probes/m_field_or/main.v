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
	println(same(h).items[7] or { 'none' })
}
