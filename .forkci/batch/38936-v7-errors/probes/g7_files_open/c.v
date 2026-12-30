module main

$if squared == 1 {
	fn selected() string {
		return 'then'
	}
} $else {
	fn selected() string {
		return 'else'
	}
}
