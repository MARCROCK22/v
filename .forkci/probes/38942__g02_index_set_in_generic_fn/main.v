struct Items {
mut:
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

fn (mut items Items) []= (i int, value int) {
	items.list[i] = value
}

fn store[T](mut x T) {
	x[0] = 5
	x[1] += 2
}

fn main() {
	mut x := Items{[1, 2]}
	store(mut x)
	println(x.list)
}
