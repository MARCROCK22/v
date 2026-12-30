fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	first := fn (n int) int {
		return n * 2
	}
	task := spawn first(3)
	println(task.wait())
	tasks := [spawn first(1), spawn first(5)]
	mut sum := 0
	for value in tasks.wait() {
		sum += value
	}
	println(sum)
	println(Box{}.n)
}
