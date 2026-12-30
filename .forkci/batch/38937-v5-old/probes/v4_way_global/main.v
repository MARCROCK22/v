import m

__global size_of_main = 9
__global kept m.Box

fn main() {
	size := 'mine'
	println(kept.s())
	println(m.Box{}.s())
	println(size_of_main)
	println(size)
}
