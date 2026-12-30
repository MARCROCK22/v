module other

pub struct Version {
pub:
	n int
}

pub fn (v Version) str() string {
	return 'm${v.n}'
}

pub fn check() {
	dump(Version{1})
}
