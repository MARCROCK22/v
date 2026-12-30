struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

own := Limits{
	size: 5
}
{
	limits := unsafe { &own }
	println(limits.size)
}
println(limits.size)
if own.size == 5 {
	limits := 'text'
	println(limits.len)
}
println(limits.size)
