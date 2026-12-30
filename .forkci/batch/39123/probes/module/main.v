import boxes { name_of }

fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

fn main() {
	f := boxes.name_of[[]int]
	println(f())
	g := name_of[map[string]int]
	println(g())
	h := boxes.name_of[[]boxes.Item]
	println(h())
	println(boxes.inside())
}
