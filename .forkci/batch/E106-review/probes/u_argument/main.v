fn first[T](l []T) T {
	return l[0]
}

fn sum(l []int) int {
	mut n := 0
	for v in l {
		n += v
	}
	return n
}

const a = sum([1, 2].map(it * 2))
const b = first([1, 2].map(it * 2))
const c = first([[1, 2].map(it * 2)])

fn main() {
	println(a + 1)
	println(b + 1)
	println(c[1] + 1)
}
