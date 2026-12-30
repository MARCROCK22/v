__global (
	a = [1, 2].map(it * 2)
	b = ['x'].map(it + 'y')
	c = [1, 2].filter(it > 1)
)

fn main() {
	println(a)
	println(b)
	println(c)
}
