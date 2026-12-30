import tags { Label }

fn takes(n int, s Label) int {
	return n + s.n
}

fn box_here() string {
	t := label(Tag{5})
	return '${t} ${takes(1, Label{})}'
}
