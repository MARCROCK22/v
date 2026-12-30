import tags { Named }

fn takes(n int, s Named) int {
	return n + s.n
}

fn box_here() string {
	t := label(Tag{5})
	return '${t} ${takes(1, Named{})}'
}
