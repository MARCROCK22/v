fn main() {
	list := [f32(1.5), 0.1, 2.5]
	println(f32(0) in list)
	println(f32(0.1) in list)
	println(f32(7) !in list)
	tenth := f32(0.1)
	println(tenth in list)
	found := false
	println(if found { f32(3) } else { f32(2.5) } in list)
	println(f32(2.5) in [f32(1.5), 0.1, 2.5]!)
	println(f32(2) in [f32(1), 2])
	mut values := map[string]f32{}
	values['a'] = 1.5
	println(values['a'] in list)
	println(0.1 in [1.5, 0.1])
}
