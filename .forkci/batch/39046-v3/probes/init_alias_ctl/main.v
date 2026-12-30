import calc
import tools as helper

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.inc(1))
	println(own_inc(1))
	println(helper.plus(1))
}
