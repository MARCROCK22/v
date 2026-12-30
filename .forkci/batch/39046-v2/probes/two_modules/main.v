import calc
import zoo

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.get())
	println(zoo.get())
	println(inc(1))
}
