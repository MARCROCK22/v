import calc

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	i := calc.get()
	println('${i.n} ${i.name}')
	println(own_inc(1))
}
