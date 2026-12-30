import shapes

fn main() {
	mut s := shapes.Item{}.shape
	if mut s is map[[2]int]string {
		s[[1, 2]!] = 'x'
		println(s[[1, 2]!] or { 'none' })
	}
}
