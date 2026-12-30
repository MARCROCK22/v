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

fn (mut i Item) grow() {
	i.n++
}

type ItemRef = &Item

const aliases = [ItemRef(&Item{})]

fn grow_ref(mut i ItemRef) {
	i.n++
}

fn main() {
	grow_ref(mut aliases[0])
	println(aliases[0].n)
}
