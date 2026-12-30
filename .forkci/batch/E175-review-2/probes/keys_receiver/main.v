__global x = {
	'k': 1
}.keys().map(it + '!')

fn main() {
	println(x)
}
