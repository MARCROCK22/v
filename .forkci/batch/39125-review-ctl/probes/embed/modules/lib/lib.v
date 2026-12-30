module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn data() string {
	return $embed_file('data.txt').to_string().trim_space()
}
