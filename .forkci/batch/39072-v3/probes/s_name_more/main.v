import m

type Items = []int

fn (i Items) total() int {
	mut n := 0
	for x in i {
		n += x
	}
	return n
}

struct Holder {
	items Items
}

fn main() {
	mut items := Items([1, 2, 3])
	h := Holder{
		items: items.clone()
	}
	println(items.first() + 1)
	println(items.reverse()[0] + 1)
	println(items.contains(2) && true)
	println(items.total() + 1)
	println(items.pop() + 1)
	println(h.items.last() + h.items.first())
	other := m.Items(['x', 'y'])
	println(other.first() + '!')
	println(other.reverse() + '!')
	println(other.contains('z') + '!')
	println(other.total() + '!')
}
