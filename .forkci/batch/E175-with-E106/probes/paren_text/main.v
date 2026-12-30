__global x = (['a', 'b'].map(it + '!'))

fn main() {
	println(x)
	println(x[0].len)
}
