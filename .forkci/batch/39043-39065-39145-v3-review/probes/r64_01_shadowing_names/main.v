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

@[params]
struct Config {
	items []Item
}

fn total(cfg Config) int {
	mut copy := cfg.items.clone()
	grow(mut copy[first])
	return copy[0].n
}

fn change(mut items []Item) {
	grow(mut items[0])
	next := fn [mut items] () int {
		grow(mut items[0])
		return items[0].n
	}
	println(next())
}

fn (mut limits Limits) change() {
	grow(mut limits.inner)
	grow(mut limits.list[first])
	for mut item in limits.list {
		grow(mut item)
	}
}

fn change_of[T](mut box Box[T]) {
	grow(mut box.value)
}

fn main() {
	mut list := [Item{}]
	change(mut list)
	println(list[0].n)
	mut own := Limits{
		list: [Item{}]
	}
	own.change()
	println(own.inner.n)
	println(own.list[0].n)
	mut own_box := Box[Item]{}
	change_of(mut own_box)
	println(own_box.value.n)
	println(total(items: [Item{}]))
	println(items[0].n + limits.inner.n + box.value.n)
}
