const as_cast_type_indexes = [1, 2]

fn main() {
	mut sum := 0
	for n in as_cast_type_indexes {
		sum += n
	}
	println(sum)
}
