module main

const five = 5
const two = 2
const minus = -5
const on = true
const name = 'x'

$if five + 1 == 6 {
	const chosen_0 = 1
} $else {
	const chosen_0 = 2
}

$if five - 1 == 6 {
	const chosen_1 = 1
} $else {
	const chosen_1 = 2
}

$if five * 2 - 1 < 14 {
	const chosen_2 = 1
} $else {
	const chosen_2 = 2
}

$if on && five + 1 == 2 * 3 {
	const chosen_3 = 1
} $else {
	const chosen_3 = 2
}

$if minus + 5 == 0 {
	const chosen_4 = 1
} $else {
	const chosen_4 = 2
}

$if linux && five % 2 == 1 {
	const chosen_5 = 1
} $else {
	const chosen_5 = 2
}

