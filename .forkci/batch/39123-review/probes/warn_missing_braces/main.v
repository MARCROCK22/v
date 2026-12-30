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
	a := []int
	b := [2]int
	c := [[]int, []int]
	d := one
	println(a.len + b.len + c.len)
	e := {
		'k': []int
	}
	println(e.len)
	println(last([]int))
}
