__global x = [1, 2, 3].map(it * 2).filter(|n| n > 2)

fn main() {
	println(x)
}
