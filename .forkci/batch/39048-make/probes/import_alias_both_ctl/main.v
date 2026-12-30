import boxes
import other as s

fn read(mine int) int {
	return boxes.Box{}.n + mine
}

fn main() {
	println(boxes.Box{}.n)
	println(s.size)
	println(read(99))
}
