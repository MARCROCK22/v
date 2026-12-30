const list = [1, 2]

fn main() {
	x := list[0] + (list[9] or { 7 })
	println(x)
}
