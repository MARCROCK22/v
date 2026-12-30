struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

const numbers = Items{[4, 5]}

@[params]
struct Options {
	n int = numbers[1]
}

fn show(o Options) {
	println(o.n)
}

fn main() {
	show()
}
