const inc = add_mut

fn add_mut(mut n ?int) {
	n = 7
}

fn main() {
	mut n := ?int(none)
	inc(mut n)
	println(n or { 0 })
}
