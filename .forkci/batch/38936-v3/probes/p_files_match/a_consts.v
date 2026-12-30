module main

const five = 5
const two = 2
const minus = -5
const on = true
const name = 'x'

$match minus {
	5 {
		const matched = 1
	}
	-4, -5 {
		const matched = 2
	}
	$else {
		const matched = 3
	}
}

const by_target = $if linux { -7 } $else { 7 }
const in_parens = (-8)

$if matched == 2 {
	const chosen_0 = 1
} $else {
	const chosen_0 = 2
}

$if by_target == -7 {
	const chosen_1 = 1
} $else {
	const chosen_1 = 2
}

$if by_target == 7 {
	const chosen_2 = 1
} $else {
	const chosen_2 = 2
}

$if in_parens == -8 {
	const chosen_3 = 1
} $else {
	const chosen_3 = 2
}

