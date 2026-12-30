import calc

fn main() {
	calc.run()
	mut c := &calc.Counter{}
	calc.act(mut c, 2)
	println(calc.act(mut c, 3))
	println(c.n)
}
