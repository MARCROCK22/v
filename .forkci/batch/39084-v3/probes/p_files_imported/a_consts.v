module main

import shape

$if shape.minus == -5 {
	const chosen_0 = 1
} $else {
	const chosen_0 = 2
}

$if shape.five == -5 {
	const chosen_1 = 1
} $else {
	const chosen_1 = 2
}

$if shape.five + 1 == 6 {
	const chosen_2 = 1
} $else {
	const chosen_2 = 2
}

$if shape.five < 6 {
	const chosen_3 = 1
} $else {
	const chosen_3 = 2
}

$if shape.five * 2 - 1 > 14 {
	const chosen_4 = 1
} $else {
	const chosen_4 = 2
}

