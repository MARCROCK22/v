fn run(mut a ?int) {
	old, step := a, 1
	a = step
	println(old or { 0 })
}

fn main() {
	mut a := ?int(5)
	run(mut a)
	println(a or { 0 })
}
