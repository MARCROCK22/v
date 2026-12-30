module one

import shape
import two

pub fn run() string {
	$if shape.size == 5 && two.size == 2 {
		return 'one 5 ' + two.run()
	} $else {
		return 'wrong'
	}
}
