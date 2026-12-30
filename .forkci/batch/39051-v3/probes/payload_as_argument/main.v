fn strings() []string {
	return ['a', 'b']
}

fn counts() map[string]int {
	return {
		'a': 1
	}
}

fn start_strings() thread []string {
	return spawn strings()
}

fn start_counts() thread map[string]int {
	return spawn counts()
}

fn wait_any[T](t thread T) T {
	return t.wait()
}

fn main() {
	println(wait_any(start_strings()))
	println(wait_any(start_counts()))
	println(wait_any(spawn strings()))
}
