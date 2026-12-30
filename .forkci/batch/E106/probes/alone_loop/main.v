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

const x = [[1, 2].map(it * 2)]

fn main() {
	for row in x {
		for n in row {
			println(n + 1)
		}
	}
	y := x[0].map(it + 1)
	println(y)
}
