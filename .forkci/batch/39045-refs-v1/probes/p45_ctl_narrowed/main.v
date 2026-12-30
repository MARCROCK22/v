type Num = int | string

fn run(mut v Num) {
	if v is string {
		s, n := v, 1
		println(s + '!')
		println(n)
	}
}

fn main() {
	mut v := Num('a')
	run(mut v)
	mut l := [Num(4)]
	for mut x in l {
		if x is int {
			a, b := x, 1
			println(a + b)
		}
	}
}
