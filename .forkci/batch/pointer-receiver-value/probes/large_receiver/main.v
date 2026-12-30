struct Big {
	data [40]int
	tail string
}

fn (b Big) sum(x int) int {
	mut s := x
	for v in b.data {
		s += v
	}
	return s + b.tail.len
}

fn main() {
	mut b := Big{
		tail: 'abc'
	}
	b.data[39] = 5
	p := &b
	f := p.sum
	println(f(1))
}
