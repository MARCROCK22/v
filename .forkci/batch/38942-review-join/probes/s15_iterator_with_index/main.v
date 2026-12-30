struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Walk {
	items Items
mut:
	i int
}

fn (mut w Walk) next() ?int {
	if w.i >= w.items.list.len {
		return none
	}
	w.i++
	return w.items[w.i - 1]
}

fn total(items Items) int {
	mut sum := 0
	for x in Walk{
		items: items
	} {
		sum += x
	}
	return sum
}

struct V {
	items Items
}

fn (a V) == (b V) bool {
	return total(a.items) == total(b.items)
}

fn main() {
	println(V{Items{[1, 4]}} in [V{Items{[1, 4]}}])
	println(V{Items{[1, 4]}} in [V{Items{[2, 4]}}])
}
