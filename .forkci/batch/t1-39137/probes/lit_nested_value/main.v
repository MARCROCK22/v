const saved = [1, 2]!

fn main() {
	x := [saved, saved]
	println(x)
	m := {
		'a': saved
	}
	println(m)
}
