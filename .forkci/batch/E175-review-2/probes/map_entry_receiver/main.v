const table = {
	'k': [1, 2]
}

__global x = table['k'].map(it * 2)

fn main() {
	println(x)
}
