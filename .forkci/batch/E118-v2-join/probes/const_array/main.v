const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

const all = [add_mut]

fn main() {
	mut a := [1]
	all[0](mut a)
	println(a)
}
