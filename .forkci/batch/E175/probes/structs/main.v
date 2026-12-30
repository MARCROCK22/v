struct P {
	n int
}

__global x = [1, 2].map(P{ n: it })

fn main() {
	println(x[1].n)
	println(x.len)
}
