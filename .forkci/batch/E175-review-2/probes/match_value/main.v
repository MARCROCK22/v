const mode = 2

__global x = match mode {
	1 { [1].map(it * 2) }
	else { [1, 2].map(it * 3) }
}

fn main() {
	println(x)
}
