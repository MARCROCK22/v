import calc

fn main() {
	mut c := &calc.Counter{}
	calc.act(mut c)
	println(c.n)
}
