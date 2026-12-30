const all = [swap]
const act = all[0]

struct Counter {
mut:
	n int
	items []int
}

fn swap(mut c &Counter) {
	c = &Counter{
		n: 5
	}
}

fn main() {
	mut c := &Counter{}
	act(mut c)
	println(c.n)
}
