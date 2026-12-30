import boxes
import other as s

fn read(sizes int) int {
	return boxes.Box{}.n + sizes
}

fn main() {
	println(boxes.Box{}.n)
	println(s.size)
	println(read(99))
}
