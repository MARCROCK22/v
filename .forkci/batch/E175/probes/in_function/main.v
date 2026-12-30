fn show() {
	println(x)
	println(x[1])
}

__global x = [1, 2].map(it * 2)

fn main() {
	show()
}
