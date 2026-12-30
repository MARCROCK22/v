import calc

fn main() {
	mut threads := []thread int{}
	for i in 0 .. 4 {
		threads << spawn calc.inc(i)
	}
	println(threads.wait())
}
