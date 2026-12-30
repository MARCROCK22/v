import calc
import base

fn main() {
	mut c := &base.Counter{}
	calc.act(mut c)
	println(c.n)
}
