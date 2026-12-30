type Items = []int

struct Box {
mut:
	items Items
}

fn (mut b Box) turn() {
	b.items = b.items.reverse()
	b.items = b.items.filter(it > 1)
	b.items << b.items.last() + 1
}

fn wrap(i Items) ?Items {
	if i.len == 0 {
		return none
	}
	return i.reverse()
}

fn main() {
	mut b := Box{
		items: Items([1, 2, 3])
	}
	b.turn()
	println(b.items)
	w := wrap(b.items) or { b.items.clone() }
	println(w)
	mut c := b.items.clone()
	c = b.items.reverse()
	println(c)
	println(b.items.clone() == b.items)
	println(b.items.reverse() == Items([3, 2, 3]))
}
