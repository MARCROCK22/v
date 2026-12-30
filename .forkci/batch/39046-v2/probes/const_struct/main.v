import calc

fn inc(n int) int {
	return n + 1
}

fn main() {
	i := calc.get()
	println('${i.n} ${i.name}')
	println(inc(1))
}
