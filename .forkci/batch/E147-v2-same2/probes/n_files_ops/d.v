module main

$if ratio / 2 < 0.5 {
	const halved = 1
} $else {
	const halved = 2
}

$if minus !in [5, 6] {
	const listed = 1
} $else {
	const listed = 2
}
