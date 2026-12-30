module main


fn main() {
	y := {'z': 1}
	x := {
		...y
		'a'
	}
	println(x)
}
