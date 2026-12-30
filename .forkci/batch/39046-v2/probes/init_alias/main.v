import calc
import tools as helper

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.inc(1))
	println(inc(1))
	println(helper.plus(1))
}
