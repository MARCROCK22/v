module one

pub struct Item {
pub:
	label string = 'one item'
}

pub struct Holder[T] {
pub:
	item T
}

pub fn (h Holder[T]) last[U](list ...U) U {
	return list[list.len - 1]
}

pub fn (h Holder[T]) describe[U](list ...U) string {
	return 'one ${list.len} ${h.last(list[0]).label}'
}

pub fn own() string {
	h := Holder[Item]{}
	return h.last(Item{}, Item{
		label: 'one last'
	}).label
}
