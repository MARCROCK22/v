struct S {
	list []int
	n    int
}

__global x = S{
	list: [1, 2].map(it * 2)
	n:    5
}

fn main() {
	println(x.list)
	println(x.n)
}
