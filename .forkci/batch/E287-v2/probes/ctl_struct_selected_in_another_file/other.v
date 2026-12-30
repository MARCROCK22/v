module main

import tags { Named }

fn count_of_struct() int {
	return Named{}.n
}
