import boxes

fn main() {
	println(boxes.Box{}.n == boxes.read())
	println(boxes.read_constant())
}
