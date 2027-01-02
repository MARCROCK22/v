const saved = [1, 2]!

fn main() {
	x := if saved[0] == 1 { saved } else { [3, 4]! }
	println(x)
}
