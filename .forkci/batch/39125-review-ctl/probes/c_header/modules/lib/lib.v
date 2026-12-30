module lib

#flag -I @VMODROOT/c
#flag -DRV_X=4
#include "val.h"

fn C.rv_val() int

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn val() int {
	return C.rv_val() + int(C.RV_MAC) * 100
}
