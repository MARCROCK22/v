import calc

fn main() {
	mut c := calc.Counter{}
	calc.inc(mut c)
	println(c.n)
}
