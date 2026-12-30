import calc

fn main() {
	mut a := [1]
	t := spawn calc.grow(mut a)
	t.wait()
	println(a)
}
