module re

const major = 0
const minor = 1
const versions = [major, minor]

pub fn pick(names []string) string {
	mut s := ''
	for index in versions {
		s += names[index]
	}
	return s + versions[1].str()
}
