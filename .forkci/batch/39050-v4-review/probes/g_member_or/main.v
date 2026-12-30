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

fn part[T](s T) string {
	return s.list()[7] or { 'none' }
}

fn main() {
	println(part(Hold{
		items: ['a', 'b', 'c']
		name: 'hold'
	}))
}
