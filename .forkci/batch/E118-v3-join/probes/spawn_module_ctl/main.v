import calc

fn main() {
	mut c := &calc.Counter{}
	t := spawn calc.count(mut c)
	t.wait()
	println(c.items)
}
