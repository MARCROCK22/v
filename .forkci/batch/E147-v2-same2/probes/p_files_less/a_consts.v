module main

const five = 5
const two = 2
const minus = -5
const on = true
const name = 'x'

$if five < 6 {
	const chosen_0 = 1
} $else {
	const chosen_0 = 2
}

$if five > 6 {
	const chosen_1 = 1
} $else {
	const chosen_1 = 2
}

$if minus < 0 {
	const chosen_2 = 1
} $else {
	const chosen_2 = 2
}

$if on && five <= 5 {
	const chosen_3 = 1
} $else {
	const chosen_3 = 2
}

$if minus > five || five >= 5 {
	const chosen_4 = 1
} $else {
	const chosen_4 = 2
}

