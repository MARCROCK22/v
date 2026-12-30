import answers

struct UnusedBox[T] {
	value T
}

fn unused_pair(n int) (UnusedBox[int], int) {
	return UnusedBox[int]{n}, n
}

fn unused_result(n u8) !(UnusedBox[u8], int) {
	return UnusedBox[u8]{n}, int(n)
}

fn main() {
	println(answers.answer())
}
