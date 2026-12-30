__global x = [1, 2].map(it * 2)[1]

fn show() {
	println(x)
}

fn main() {
	show()
}
