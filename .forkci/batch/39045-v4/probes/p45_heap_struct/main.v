@[heap]
struct Node {
mut:
	n int
}

fn run(mut c Node) {
	old, step := c, 1
	c.n += step
	println(old.n)
	println(c.n)
}

fn main() {
	mut c := Node{
		n: 3
	}
	run(mut c)
	mut l := [Node{ n: 7 }]
	for mut x in l {
		a, b := x, 2
		x.n += b
		println(a.n)
		println(x.n)
	}
}
