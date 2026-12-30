type Items = []int
fn take(i Items) int {
	return i.len
}

fn same(i Items) Items {
	return i.clone()
}

fn big(i Items) Items {
	return i.filter(it > 1)
}

fn turn(i Items) Items {
	return i.reverse()
}

struct Box {
mut:
	items Items
}

fn main() {
	mut a := Items([1, 2, 3])
	println(take(a.clone()) + take(a.filter(it > 1)) + take(a.reverse()) + take(a.sorted()))
	println(same(a))
	println(big(a))
	println(turn(a))
	mut b := Box{
		items: a.clone()
	}
	b.items = a.reverse()
	println(b.items)
	a = a.clone()
	a = a.filter(it > 1)
	println(a)
	a << a.clone()
	println(a.len)
	c := if a.len > 1 { a.clone() } else { a }
	println(c.len)
}
