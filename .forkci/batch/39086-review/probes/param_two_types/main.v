fn apply[A, B](f fn (A) B, a A) B {
	t := spawn f(a)
	r := t.wait()
	return r
}

fn main() {
	r := apply(fn (n int) []string {
		return ['${n}', 'z']
	}, 3)
	println(r)
	s := apply(fn (s string) [][]int {
		return [[s.len]]
	}, 'abc')
	println(s)
}
