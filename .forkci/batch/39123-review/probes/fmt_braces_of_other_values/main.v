fn one[A]() string {
	return A.name
}

fn two[A, B]() string {
	return '${A.name} ${B.name}'
}

fn last[A](a A) A {
	return a
}

fn call(f fn () string) string {
	return f()
}

fn main() {
	a := []int{}
	b := [][]int{len: 2, init: []int{len: 1}}
	c := map[string][]int{}
	d := [2]int{}
	xs := [a, []int{}, [1]]
	println(a.len + b[1].len + c.len + d[1] + xs[xs.len - 1][0])
	println([][]int{len: 3}[1].len)
	mut m := map[[2]int]map[string]int{}
	m[[2]int{}] = map[string]int{}
	println(m[[1, 2]!].len)
}
