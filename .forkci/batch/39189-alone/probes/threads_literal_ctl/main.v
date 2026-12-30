import calc

fn main() {
	threads := [spawn calc.inc(1), spawn calc.inc(2)]
	println(threads.wait())
}
