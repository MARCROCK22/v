struct P {
	x int
}

fn two(a int, b int) int {
	return a * 100 + b
}

fn main() {
	i := 5
	println([two(i -1, 2), 3])
	println([(i -1), 3])
	println([P{ x: i -1 }.x])
	println([]int{len: 3, init: index -1})
	println([1, 2].map(it -1))
	println([[]int{len: i -4}.len])
	println([[1, 2, 3][i -4]])
}
