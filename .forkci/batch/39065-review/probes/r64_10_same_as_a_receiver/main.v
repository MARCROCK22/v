import config

struct Item {
mut:
	n int
}

struct Base {
mut:
	low Item
}

struct Limits {
	Base
mut:
	inner Item
	ref   &Item = unsafe { nil }
	list  []Item
	fixed [2]Item
	opt   ?Item
}

struct Box[T] {
mut:
	value T
}

const items = [Item{}, Item{}]
const refs = [&Item{}, &Item{}]
const rows = [[Item{}], [Item{}]]
const first = 0
const limits = Limits{
	ref:  &Item{}
	list: [Item{}]
}
const box = Box[Item]{}
const state = &Limits{
	ref:  &Item{}
	list: [Item{}]
}

fn grow(mut i Item) {
	i.n++
}

fn raise(mut i config.Item) {
	i.n++
}

fn (mut i Item) grow() {
	i.n++
}

fn main() {
	grow(mut items[0])
	grow(mut refs[0])
	grow(mut rows[0][0])
	grow(mut limits.inner)
	grow(mut limits.low)
	grow(mut limits.ref)
	grow(mut limits.list[0])
	grow(mut limits.fixed[1])
	grow(mut box.value)
	grow(mut state.inner)
	grow(mut state.list[0])
	raise(mut config.numbers[0])
	raise(mut config.table.item)
	unsafe {
		grow(mut items[0])
	}
	println(items[0].n)
}
