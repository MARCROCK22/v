fn main() {
	mut m := {
		'k': 3
	}
	for k, mut v in m {
		println([v])
		println({
			k: v
		})
		v = 4
	}
	println(m)
}
