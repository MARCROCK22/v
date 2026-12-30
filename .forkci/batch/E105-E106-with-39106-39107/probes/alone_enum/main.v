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

const x = [[0, 1].map(if it == 0 { Color.red } else { Color.green })]

fn main() {
	println(x)
	println(x[0][1] == .green)
}
