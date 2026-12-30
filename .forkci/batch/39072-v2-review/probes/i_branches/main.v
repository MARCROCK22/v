type Items = []int

fn pick(items Items, last bool) int {
	x := if last { items.last() } else { items.first() }
	y := match last {
		true { items.last() }
		else { 0 }
	}
	return x + y
}

fn both(items Items) (int, int) {
	return items.first(), items.last()
}

fn main() {
	items := Items([1, 2])
	println(pick(items, true))
	a, b := both(items)
	println(a + b)
	println(items.last() > 1 && items.first() in items)
	println(items.last() in [1, 2])
	assert items.last() + 1 == 3
	assert items.last() == 2
	add := fn [items] () int {
		return items.last() + 1
	}
	println(add())
	for x in items.reverse() {
		println(x + 1)
	}
	for i, x in items.filter(it > 1) {
		println(i + x)
	}
	println(-items.last())
}
