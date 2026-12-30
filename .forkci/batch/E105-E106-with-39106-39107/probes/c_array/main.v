type Value = []int | int | map[string]int

const value = Value([1, 2])

fn run() {
	match value {
		int { println(value) }
		[]int { println(value[1] + value.len) }
		map[string]int { println(value.len) }
	}
}

fn main() {
	run()
}
