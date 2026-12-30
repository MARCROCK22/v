struct Counter {
mut:
	list []int
}

__global x = Counter{
	list: [1, 2].map(it * 2)
}

fn main() {
	x.list << 9
	println(x.list)
}
