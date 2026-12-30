__global x = [200]int{init: index}.map(it * 2)

fn main() {
	mut n := 0
	for v in x {
		n += v
	}
	println(n)
	println(x[199])
}
