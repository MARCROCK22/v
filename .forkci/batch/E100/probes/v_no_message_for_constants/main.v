module main

const batch_width = $if linux && !foo ? { 7 } $else { 9 }
const other_width = $if linux { -7 } $else { -9 }

$if batch_width == 7 {
	const os_width = 1
} $else {
	const os_width = 2
}

$if other_width == -7 && other_width < 0 {
	const other_sign = 1
} $else {
	const other_sign = 2
}

$if batch_width + 1 == 8 {
	const next_width = 1
} $else {
	const next_width = 2
}

fn main() {
	println('${batch_width} ${other_width} ${os_width} ${other_sign} ${next_width}')
}
