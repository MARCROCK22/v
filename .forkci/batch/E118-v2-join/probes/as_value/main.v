const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

fn call(f fn (mut []int), mut a []int) {
	f(mut a)
}

fn main() {
	mut a := [1]
	call(inc, mut a)
	f := inc
	f(mut a)
	println(a)
}
