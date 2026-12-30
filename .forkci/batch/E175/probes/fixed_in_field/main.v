struct S {
	a [3]int
}

__global x = S{
	a: [1, 2, 3]!.map(it * 2)
}

fn main() {
	println(x.a)
}
