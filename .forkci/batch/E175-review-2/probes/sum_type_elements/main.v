type Value = int | string

__global x = [1, 2].map(Value(it))

fn main() {
	println(x.len)
	println(x[1] is int)
}
