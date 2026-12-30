struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list}'
}

r := Receiver{}
println(r.show(1, 2))
