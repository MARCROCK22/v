const act = unsafe { add_mut }

fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	mut a := [1]
	act(mut a)
	println(a)
}
