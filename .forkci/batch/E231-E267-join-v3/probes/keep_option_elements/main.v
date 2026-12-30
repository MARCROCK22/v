fn main() {
	list := [?int(1), none]
	for i in 0 .. 3 {
		value := list[i] or { -1 }
		println(value)
	}
}
