module main

$if ~flags == 6 {
	const inverted = 1
} $else {
	const inverted = 2
}

$if flags ** 2 == 25 {
	const powered = 1
} $else {
	const powered = 2
}
