struct Box {
	v int
	l []int
}

mut a := [1, 2]
for mut x in a {
	b := Box{
		v: x
		l: [x]
	}
	x += 5
	println(b.v)
	println(b.l)
	println({
		'k': x
	})
	println({
		x: 'k'
	})
}
