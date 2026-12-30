import calc
import zoo

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.get())
	println(inc(1))
	println(zoo.inc('a', 'b'))
}
