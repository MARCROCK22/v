type Value = []int | int | map[string]int

fn run(value Value) {
	match value {
		int { println(value) }
		[]int { println(value[1] + value.len) }
		map[string]int { println(value.len) }
	}
}

fn main() {
	run([1, 2])
}
