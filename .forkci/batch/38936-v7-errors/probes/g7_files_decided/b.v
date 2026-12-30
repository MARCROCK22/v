module main

$if low ** 2 == 25 {
	const squared = 1
} $else {
	const squared = 2
}

$if low << 1 == -10 {
	const shifted = 1
} $else {
	const shifted = 2
}
