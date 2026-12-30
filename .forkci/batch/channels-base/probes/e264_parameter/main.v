import geo

fn first(values geo.Hidden) int {
	return values[0]
}

fn main() {
	println(first([1, 2]))
}
