struct Square {}

type Shape = map[[2]int]string | Square

struct Item {
	n     int
	shape Shape = Shape{}
}

fn main() {
	mut s := Item{}.shape
	if mut s is map[[2]int]string {
		s[[1, 2]!] = 'x'
		println(s.len)
	}
}
