const x = unsafe { [1, 2].map(it * 2) }

fn main() {
	println(x[1] + x.len)
}
