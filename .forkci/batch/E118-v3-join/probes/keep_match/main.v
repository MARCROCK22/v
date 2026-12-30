const size = 1
const act = match size {
	1 { add_mut }
	else { add_two }
}

fn add_mut(mut n []int) {
	n << 1000
}

fn add_two(mut n []int) {
	n << 2
}

fn main() {
	mut a := [1]
	act(mut a)
	println(a)
}
