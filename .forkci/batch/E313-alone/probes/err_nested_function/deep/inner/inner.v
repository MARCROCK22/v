module inner

fn secret() int {
	return 3
}

pub fn open() int {
	return secret()
}
