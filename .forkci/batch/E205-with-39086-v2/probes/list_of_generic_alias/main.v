type List[T] = []T

struct Job[T] {
	t thread []List[T]
}

fn lists[U](x U) []List[U] {
	return [List[U]([x])]
}

fn main() {
	j := Job[int]{
		t: spawn lists(1)
	}
	println(j.t.wait().len)
}
