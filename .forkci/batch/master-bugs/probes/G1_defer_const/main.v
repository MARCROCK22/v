const limit = [1, 2]

fn main() {
	defer {
		limit[0] = 5
	}
	println(limit)
}
