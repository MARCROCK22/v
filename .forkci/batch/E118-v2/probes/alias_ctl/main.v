type Ints = []int

fn add_mut(mut n Ints) {
	n << 1000
}

fn main() {
	inc := add_mut
	mut a := Ints([1])
	inc(mut a)
	println(a.len)
}
