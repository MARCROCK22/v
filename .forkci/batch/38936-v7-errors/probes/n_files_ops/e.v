module main

$if masked == 1 && inverted == 2 && halved & 2 == 2 {
	fn selected() string {
		return 'yes'
	}
} $else {
	fn selected() string {
		return 'no'
	}
}
