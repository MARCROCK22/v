const inc = count

struct Counter {
mut:
	n int
	items []int
}

fn count(mut c Counter) {
	c.n++
	c.items << c.n
}

fn main() {
	mut cs := [Counter{}, Counter{ n: 4 }]
	for mut c in cs {
		inc(mut c)
	}
	println(cs.map(it.n))
}
