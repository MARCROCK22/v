pub struct Square {}

pub type Shape = map[[2]int]string | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

fn main() {
	mut s := Item{}.shape
	if mut s is map[[2]int]string {
		s[[1, 2]!] = 'x'
		println(s[[1, 2]!] or { 'none' })
	}
}
