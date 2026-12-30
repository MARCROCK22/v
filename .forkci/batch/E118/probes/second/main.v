const inc = add_mut

fn add_mut(v int, mut n []int, s string) {
	n << v + s.len
}

fn main() {
	mut a := [1]
	inc(5, mut a, 'abc')
	println(a)
}
