const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

const again = inc

fn main() {
	mut a := [1]
	again(mut a)
	println(a)
}
