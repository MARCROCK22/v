import calc

fn main() {
	mut c := &calc.Counter{}
	t := spawn calc.inc(mut c)
	t.wait()
	println(c.items)
}
