module main

$if flags & 4 == 4 {
	const masked = 1
} $else {
	const masked = 2
}

$if 1 << flags == 32 {
	const shifted = 1
} $else {
	const shifted = 2
}
