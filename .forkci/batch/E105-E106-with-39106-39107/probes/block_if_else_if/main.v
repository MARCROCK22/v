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

const x = if !yes() { [0].map(it) } else if yes() { [1, 2].map(it * 2) } else { [1] }

fn main() {
	println(x)
	println(x[1] + x.len)
	println(total(x))
	println(typeof(x).name)
}
