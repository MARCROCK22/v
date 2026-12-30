struct Table {
	n int
}

fn (t Table) [] (xs []int) int {
	return xs.len + t.n
}

fn one[A]() string {
	return A.name
}

fn main() {
	s := Table{1}
	println(s[[]int{len: 3}])
	println(s[[4, 5]])
	println(one[int]())
}
