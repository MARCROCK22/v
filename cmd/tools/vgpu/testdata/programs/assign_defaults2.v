@[has_globals]
module main

__global ticks = 0

fn tick(s string) int {
	print(s + ' ')
	ticks++
	return ticks
}

struct Item {
	value int = tick('item')
	other int
}

struct Base {
	id   int
	item Item
}

struct Group {
	Base
	one   Item
	items [2]Item
	last  int    = tick('last')
	wide  [2]int = [tick('n0'), tick('n1')]!
}

@[params]
struct Options {
	item Item
	n    int = tick('n')
}

fn use(o Options) int {
	return o.item.value
}

struct Wide {
	a0  int
	a1  int
	a2  int
	a3  int
	a4  int
	a5  int
	a6  int
	a7  int
	a8  int
	a9  int
	b0  int
	b1  int
	b2  int
	b3  int
	b4  int
	b5  int
	b6  int
	b7  int
	b8  int
	b9  int
	c0  int
	c1  int
	c2  int
	c3  int
	c4  int
	c5  int
	c6  int
	c7  int
	c8  int
	c9  int
	d0  int
	d1  int
	d2  int
	d3  int
	d4  int = tick('d4')
	d5  int = tick('d5')
	sub Item
}

fn main() {
	_ := Group{}
	println('1')
	_ := Group{
		one:   Item{
			value: 1
		}
		items: [Item{
			value: 1
		}, Item{
			value: 2
		}]!
	}
	println('2')
	g := Group{
		Base: Base{
			item: Item{
				value: 7
			}
		}
		wide: [1, 2]!
	}
	println('3')
	_ := Group{
		...g
		last: 3
	}
	println('4')
	_ := &Group{
		items: g.items
		last:  0
	}
	println('5')
	println(use(item: Item{ value: 5 }))
	println(use(n: 2))
	println(use())
	w := Wide{
		d5:  3
		sub: Item{
			value: 9
		}
	}
	println('${w.d4 > 0} ${w.d5} ${w.sub.value}')
	z := Wide{
		d4: 1
	}
	println('${z.d4} ${z.d5 > 1}')
}
