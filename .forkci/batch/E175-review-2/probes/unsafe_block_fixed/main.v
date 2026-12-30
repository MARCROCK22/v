__global x = unsafe { [1, 2]!.map(it * 2) }

fn main() {
	println(x)
}
