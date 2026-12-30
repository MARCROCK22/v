__global x = [1, 2].map(it * 2).filter(it > 2)

fn show() {
	println(x)
}

fn main() {
	show()
}
