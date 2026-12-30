__global x = [1, 2].map(it * 2).len + [1, 2, 3].count(it > 1)

fn main() {
	println(x)
}
