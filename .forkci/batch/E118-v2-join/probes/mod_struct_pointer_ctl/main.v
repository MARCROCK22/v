import calc

fn main() {
	calc.run()
	act := calc.act
	mut c := &calc.Counter{}
	act(mut c, 2)
	println(act(mut c, 3))
	println(c.n)
}
