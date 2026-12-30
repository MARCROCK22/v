module calc

const total = sum

fn sum(n ...int) int {
	mut s := 0
	for x in n {
		s += x
	}
	return s
}

pub fn get() string {
	f := total
	return '${total(1, 2, 3)} ${f(4, 5)}'
}
