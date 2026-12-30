import calc
import zoo

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.get())
	println(zoo.get())
	println(own_inc(1))
}
