fn add_mut(v int, mut n []int, s string) {
	n << v + s.len
}

fn main() {
	inc := add_mut
	mut a := [1]
	inc(5, mut a, 'abc')
	println(a)
}
