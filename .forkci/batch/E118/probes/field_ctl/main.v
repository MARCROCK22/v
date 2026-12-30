struct Counter {
mut:
	n int
	items []int
}

fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	inc := add_mut
	mut c := Counter{}
	inc(mut c.items)
	println(c.items)
}
