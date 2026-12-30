struct Item {
	name string
	size int
}

enum Color {
	red
	green
}

type Items = []int
type Text = int | string

fn yes() bool {
	return true
}

fn double(n int) int {
	return n * 2
}

fn some(n int) ?int {
	return n
}

fn total(list []int) int {
	mut sum := 0
	for n in list {
		sum += n
	}
	return sum
}

const x = [[Item{'a', 1}, Item{'b', 2}].map(it.name)]

fn main() {
	println(x)
	println(x[0][0].len)
	println(typeof(x).name)
}
