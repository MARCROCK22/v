struct Item {
mut:
	n int
}

fn (i &Item) twice() int {
	return i.n * 2
}

fn number(i &Item) int {
	return i.n
}

fn same(i &Item) &Item {
	return unsafe { i }
}

fn swap(mut p []int, mut q []int) {
	p, q = q, p
}

fn main() {
	mut p := [1]
	mut q := [2, 3]
	swap(mut p, mut q)
	println(p)
	println(q)
}
