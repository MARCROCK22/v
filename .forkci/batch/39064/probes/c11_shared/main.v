struct Item {
mut:
	n    int
	list []int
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
	sides []int
	fixed [2]Item
	table map[string]Item
}

struct Box[T] {
mut:
	value T
	sides []int
}

interface Counter {
mut:
	n int
}

type Any = Item | int

const items = [Item{}, Item{}]
const refs = [&Item{}]
const fixed = [Item{}, Item{}]!
const rows = [[1, 2], [3, 4]]
const table = {
	'a': Item{}
}
const limits = Limits{
	ref:   &Item{}
	sides: [1, 2]
}
const box = Box[Item]{
	sides: [1, 2]
}
const state = &Limits{
	ref:   &Item{}
	sides: [1, 2]
}
const counters = [Counter(Item{})]
const all = [Any(Item{})]

fn grow(mut i Item) {
	i.n++
}

fn grow_any[T](mut i T) {
	i.n++
}

fn fill(mut s []int) {
	s[0] = 9
}

fn fill_fixed(mut s [2]Item) {
	s[0].n = 9
}

fn count(mut c Counter) {
	c.n++
}

fn set(mut a Any) {
	a = Any(3)
}

fn two(mut a Item, n int, mut b Item) {
	a.n += n
	b.n += n
}

fn (i Item) add_to(mut other Item) {
	other.n += i.n + 1
}

@[unsafe]
fn unsafe_grow(mut i Item) {
	i.n++
}

struct App {
mut:
	items shared []Item
}

fn main() {
	shared items := [Item{}]
	lock items {
		grow(mut items[0])
	}
	mut app := App{}
	lock app.items {
		app.items << Item{}
		grow(mut app.items[0])
		println(app.items[0].n)
	}
	rlock items {
		println(items[0].n)
	}
}
