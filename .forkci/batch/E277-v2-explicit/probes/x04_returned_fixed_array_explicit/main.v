fn add(mut xs [4]int, x int) int {
	xs[0] += x
	return xs[0]
}

@[noinline]
fn overwrite_stack(seed int) int {
	mut buffer := [512]int{}
	for i in 0 .. buffer.len {
		buffer[i] = seed + i
	}
	mut sum := 0
	for value in buffer {
		sum += value
	}
	return sum
}

@[noinline]
fn make() fn (int) int {
	mut xs := [10, 20, 30, 40]!
	return fn [mut xs] (x int) int {
		return add(mut xs, x) + xs[1]
	}
}

fn main() {
	f := make()
	println(overwrite_stack(7))
	println(f(1))
}
