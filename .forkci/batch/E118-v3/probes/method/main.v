const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

struct Bag {
mut:
	items []int
}

fn (mut b Bag) grow() {
	inc(mut b.items)
}

fn main() {
	mut b := Bag{}
	b.grow()
	println(b.items)
}
