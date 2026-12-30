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

const x = [['a'].map(Item{it, it.len})]

fn main() {
	println(x[0][0].name)
	println(x[0][0].size + 1)
	println(typeof(x).name)
}
