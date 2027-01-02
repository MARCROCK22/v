@[has_globals]
module main

__global ticks = 0

fn tick() int {
	ticks++
	return ticks
}

struct Item {
	value int = tick()
	other int
}

struct Group {
	items [3]Item
}

struct Outer {
	group Group
}

fn main() {
	ticks = 0
	g := Outer{}
	println(ticks)
	a := g.group.items[0].value
	b := g.group.items[1].value
	c := g.group.items[2].value
	println(a + b + c)
	println(a != b && a != c && b != c)
	println(a > 0 && b > 0 && c > 0)
	println(g.group.items[1].other)
	given := Group{
		items: [Item{
			value: 8
		}, Item{
			value: 9
		}, Item{
			value: 10
		}]!
	}
	println(ticks)
	println(given.items[0].value)
	println(given.items[2].value)
	println(given.items[2].other)
}
