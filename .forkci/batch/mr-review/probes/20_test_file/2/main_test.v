import answers
import lib

fn test_used() {
	assert lib.used() == 1
	assert answers.answer() == 42
}
