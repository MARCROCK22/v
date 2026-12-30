module calc

const loud = shout

fn shout(s string) string {
	return s.to_upper()
}

pub fn get() string {
	return loud('a')
}
