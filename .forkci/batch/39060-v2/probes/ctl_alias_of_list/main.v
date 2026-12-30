type Ints = []int

fn (l Ints) total[U]() U {
	mut n := U(0)
	for x in l {
		n += U(x)
	}
	return n
}

fn main() {
	println(Ints([1, 2]).total[f64]())
}
