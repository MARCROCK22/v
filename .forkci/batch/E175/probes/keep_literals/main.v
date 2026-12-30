struct P {
	n int
}

__global a = [1, 2]
__global b = [1, 2]!
__global c = {
	'k': 1
}
__global d = [][]int{len: 2, init: [index]}
__global e = &P{ n: 3 }

fn main() {
	println(a)
	println(b)
	println(c)
	println(d)
	println(e.n)
}
