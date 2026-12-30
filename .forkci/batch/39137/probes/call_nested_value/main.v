const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	x := [saved, saved]
	println(x)
	m := {
		'a': saved
	}
	println(m)
}
