import calc as c

struct Local {
	inc fn (int) int @[required]
}

fn main() {
	calc := Local{
		inc: fn (n int) int {
			return n + 1
		}
	}
	println(calc.inc(4))
	mut a := [1]
	c.inc(mut a)
	println(a)
}
