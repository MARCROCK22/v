struct Counter {
mut:
	lengths   int
	functions int
}

fn (mut c Counter) check(name string, constant int, by_name int, in_text int, stored int, stored_length int) {
	if constant == by_name && constant == in_text && stored == stored_length {
		return
	}
	c.lengths++
	if c.lengths < 8 {
		println('${name}: constant ${constant}, lengths ${by_name} ${in_text}, stored ${stored}, its length ${stored_length}')
	}
}

fn (mut c Counter) compare(name string, constant int, function int) {
	if constant == function {
		return
	}
	c.functions++
	if c.functions < 8 {
		eprintln('function: ${name}: constant ${constant}, function ${function}')
	}
}

const i8_a = i8(-100)
const i8_b = i8(127)
const u8_a = u8(200)
const u8_b = u8(7)
const i16_a = i16(-32000)
const i16_b = i16(30)
const u16_a = u16(65200)
const u16_b = u16(8384)
const i32_a = i32(-300)
const i32_b = i32(2147483000)
const u32_a = u32(4294967000)
const u32_b = u32(9)
const i64_a = i64(70000)
const i64_b = i64(-5000000000)
const u64_a = u64(5000000000)
const u64_b = u64(3)
const int_a = int(5)
const int_b = int(-77)
const lit_a = 300
const lit_b = -7
const sum_a = 2 + 3
const sum_b = 40 - 50
const rune_a = rune(97)
const rune_b = rune(9731)
const usize_a = usize(12)
const usize_b = usize(5000000000)
const isize_a = isize(-12)
const isize_b = isize(90)
const char_a = `a`
const char_b = `z`
const size_a = sizeof(u16)
const size_b = sizeof(u64)

const copy0 = i8(i8_a) // #0
const size0 = (int(i8(i8_a)) & 1023) + 1 // #0
const stored0 = (int(copy0) & 1023) + 1 // #0
fn value_0() int { return (int(i8(i8_a)) & 1023) + 1 } // #0
fn from_copy_0() int { return (int(copy0) & 1023) + 1 } // #0
const copy1 = i8(i8_b) // #1
const size1 = (int(i8(i8_b)) & 1023) + 1 // #1
const stored1 = (int(copy1) & 1023) + 1 // #1
fn value_1() int { return (int(i8(i8_b)) & 1023) + 1 } // #1
fn from_copy_1() int { return (int(copy1) & 1023) + 1 } // #1
const copy2 = i8(u8_a) // #2
const size2 = (int(i8(u8_a)) & 1023) + 1 // #2
const stored2 = (int(copy2) & 1023) + 1 // #2
fn value_2() int { return (int(i8(u8_a)) & 1023) + 1 } // #2
fn from_copy_2() int { return (int(copy2) & 1023) + 1 } // #2
const copy3 = i8(u8_b) // #3
const size3 = (int(i8(u8_b)) & 1023) + 1 // #3
const stored3 = (int(copy3) & 1023) + 1 // #3
fn value_3() int { return (int(i8(u8_b)) & 1023) + 1 } // #3
fn from_copy_3() int { return (int(copy3) & 1023) + 1 } // #3
const copy4 = i8(i16_a) // #4
const size4 = (int(i8(i16_a)) & 1023) + 1 // #4
const stored4 = (int(copy4) & 1023) + 1 // #4
fn value_4() int { return (int(i8(i16_a)) & 1023) + 1 } // #4
fn from_copy_4() int { return (int(copy4) & 1023) + 1 } // #4
const copy5 = i8(i16_b) // #5
const size5 = (int(i8(i16_b)) & 1023) + 1 // #5
const stored5 = (int(copy5) & 1023) + 1 // #5
fn value_5() int { return (int(i8(i16_b)) & 1023) + 1 } // #5
fn from_copy_5() int { return (int(copy5) & 1023) + 1 } // #5
const copy6 = i8(u16_a) // #6
const size6 = (int(i8(u16_a)) & 1023) + 1 // #6
const stored6 = (int(copy6) & 1023) + 1 // #6
fn value_6() int { return (int(i8(u16_a)) & 1023) + 1 } // #6
fn from_copy_6() int { return (int(copy6) & 1023) + 1 } // #6
const copy7 = i8(u16_b) // #7
const size7 = (int(i8(u16_b)) & 1023) + 1 // #7
const stored7 = (int(copy7) & 1023) + 1 // #7
fn value_7() int { return (int(i8(u16_b)) & 1023) + 1 } // #7
fn from_copy_7() int { return (int(copy7) & 1023) + 1 } // #7
const copy8 = i8(i32_a) // #8
const size8 = (int(i8(i32_a)) & 1023) + 1 // #8
const stored8 = (int(copy8) & 1023) + 1 // #8
fn value_8() int { return (int(i8(i32_a)) & 1023) + 1 } // #8
fn from_copy_8() int { return (int(copy8) & 1023) + 1 } // #8
const copy9 = i8(i32_b) // #9
const size9 = (int(i8(i32_b)) & 1023) + 1 // #9
const stored9 = (int(copy9) & 1023) + 1 // #9
fn value_9() int { return (int(i8(i32_b)) & 1023) + 1 } // #9
fn from_copy_9() int { return (int(copy9) & 1023) + 1 } // #9
const copy10 = i8(u32_a) // #10
const size10 = (int(i8(u32_a)) & 1023) + 1 // #10
const stored10 = (int(copy10) & 1023) + 1 // #10
fn value_10() int { return (int(i8(u32_a)) & 1023) + 1 } // #10
fn from_copy_10() int { return (int(copy10) & 1023) + 1 } // #10
const copy11 = i8(u32_b) // #11
const size11 = (int(i8(u32_b)) & 1023) + 1 // #11
const stored11 = (int(copy11) & 1023) + 1 // #11
fn value_11() int { return (int(i8(u32_b)) & 1023) + 1 } // #11
fn from_copy_11() int { return (int(copy11) & 1023) + 1 } // #11
const copy12 = i8(i64_a) // #12
const size12 = (int(i8(i64_a)) & 1023) + 1 // #12
const stored12 = (int(copy12) & 1023) + 1 // #12
fn value_12() int { return (int(i8(i64_a)) & 1023) + 1 } // #12
fn from_copy_12() int { return (int(copy12) & 1023) + 1 } // #12
const copy13 = i8(i64_b) // #13
const size13 = (int(i8(i64_b)) & 1023) + 1 // #13
const stored13 = (int(copy13) & 1023) + 1 // #13
fn value_13() int { return (int(i8(i64_b)) & 1023) + 1 } // #13
fn from_copy_13() int { return (int(copy13) & 1023) + 1 } // #13
const copy14 = i8(u64_a) // #14
const size14 = (int(i8(u64_a)) & 1023) + 1 // #14
const stored14 = (int(copy14) & 1023) + 1 // #14
fn value_14() int { return (int(i8(u64_a)) & 1023) + 1 } // #14
fn from_copy_14() int { return (int(copy14) & 1023) + 1 } // #14
const copy15 = i8(u64_b) // #15
const size15 = (int(i8(u64_b)) & 1023) + 1 // #15
const stored15 = (int(copy15) & 1023) + 1 // #15
fn value_15() int { return (int(i8(u64_b)) & 1023) + 1 } // #15
fn from_copy_15() int { return (int(copy15) & 1023) + 1 } // #15
const copy16 = i8(int_a) // #16
const size16 = (int(i8(int_a)) & 1023) + 1 // #16
const stored16 = (int(copy16) & 1023) + 1 // #16
fn value_16() int { return (int(i8(int_a)) & 1023) + 1 } // #16
fn from_copy_16() int { return (int(copy16) & 1023) + 1 } // #16
const copy17 = i8(int_b) // #17
const size17 = (int(i8(int_b)) & 1023) + 1 // #17
const stored17 = (int(copy17) & 1023) + 1 // #17
fn value_17() int { return (int(i8(int_b)) & 1023) + 1 } // #17
fn from_copy_17() int { return (int(copy17) & 1023) + 1 } // #17
const copy18 = i8(lit_a) // #18
const size18 = (int(i8(lit_a)) & 1023) + 1 // #18
const stored18 = (int(copy18) & 1023) + 1 // #18
fn value_18() int { return (int(i8(lit_a)) & 1023) + 1 } // #18
fn from_copy_18() int { return (int(copy18) & 1023) + 1 } // #18
const copy19 = i8(lit_b) // #19
const size19 = (int(i8(lit_b)) & 1023) + 1 // #19
const stored19 = (int(copy19) & 1023) + 1 // #19
fn value_19() int { return (int(i8(lit_b)) & 1023) + 1 } // #19
fn from_copy_19() int { return (int(copy19) & 1023) + 1 } // #19
const copy20 = i8(sum_a) // #20
const size20 = (int(i8(sum_a)) & 1023) + 1 // #20
const stored20 = (int(copy20) & 1023) + 1 // #20
fn value_20() int { return (int(i8(sum_a)) & 1023) + 1 } // #20
fn from_copy_20() int { return (int(copy20) & 1023) + 1 } // #20
const copy21 = i8(sum_b) // #21
const size21 = (int(i8(sum_b)) & 1023) + 1 // #21
const stored21 = (int(copy21) & 1023) + 1 // #21
fn value_21() int { return (int(i8(sum_b)) & 1023) + 1 } // #21
fn from_copy_21() int { return (int(copy21) & 1023) + 1 } // #21
const copy22 = i8(rune_a) // #22
const size22 = (int(i8(rune_a)) & 1023) + 1 // #22
const stored22 = (int(copy22) & 1023) + 1 // #22
fn value_22() int { return (int(i8(rune_a)) & 1023) + 1 } // #22
fn from_copy_22() int { return (int(copy22) & 1023) + 1 } // #22
const copy23 = i8(rune_b) // #23
const size23 = (int(i8(rune_b)) & 1023) + 1 // #23
const stored23 = (int(copy23) & 1023) + 1 // #23
fn value_23() int { return (int(i8(rune_b)) & 1023) + 1 } // #23
fn from_copy_23() int { return (int(copy23) & 1023) + 1 } // #23
const copy24 = i8(usize_a) // #24
const size24 = (int(i8(usize_a)) & 1023) + 1 // #24
const stored24 = (int(copy24) & 1023) + 1 // #24
fn value_24() int { return (int(i8(usize_a)) & 1023) + 1 } // #24
fn from_copy_24() int { return (int(copy24) & 1023) + 1 } // #24
const copy25 = i8(usize_b) // #25
const size25 = (int(i8(usize_b)) & 1023) + 1 // #25
const stored25 = (int(copy25) & 1023) + 1 // #25
fn value_25() int { return (int(i8(usize_b)) & 1023) + 1 } // #25
fn from_copy_25() int { return (int(copy25) & 1023) + 1 } // #25
const copy26 = i8(isize_a) // #26
const size26 = (int(i8(isize_a)) & 1023) + 1 // #26
const stored26 = (int(copy26) & 1023) + 1 // #26
fn value_26() int { return (int(i8(isize_a)) & 1023) + 1 } // #26
fn from_copy_26() int { return (int(copy26) & 1023) + 1 } // #26
const copy27 = i8(isize_b) // #27
const size27 = (int(i8(isize_b)) & 1023) + 1 // #27
const stored27 = (int(copy27) & 1023) + 1 // #27
fn value_27() int { return (int(i8(isize_b)) & 1023) + 1 } // #27
fn from_copy_27() int { return (int(copy27) & 1023) + 1 } // #27
const copy28 = i8(char_a) // #28
const size28 = (int(i8(char_a)) & 1023) + 1 // #28
const stored28 = (int(copy28) & 1023) + 1 // #28
fn value_28() int { return (int(i8(char_a)) & 1023) + 1 } // #28
fn from_copy_28() int { return (int(copy28) & 1023) + 1 } // #28
const copy29 = i8(char_b) // #29
const size29 = (int(i8(char_b)) & 1023) + 1 // #29
const stored29 = (int(copy29) & 1023) + 1 // #29
fn value_29() int { return (int(i8(char_b)) & 1023) + 1 } // #29
fn from_copy_29() int { return (int(copy29) & 1023) + 1 } // #29
const copy30 = i8(size_a) // #30
const size30 = (int(i8(size_a)) & 1023) + 1 // #30
const stored30 = (int(copy30) & 1023) + 1 // #30
fn value_30() int { return (int(i8(size_a)) & 1023) + 1 } // #30
fn from_copy_30() int { return (int(copy30) & 1023) + 1 } // #30
const copy31 = i8(size_b) // #31
const size31 = (int(i8(size_b)) & 1023) + 1 // #31
const stored31 = (int(copy31) & 1023) + 1 // #31
fn value_31() int { return (int(i8(size_b)) & 1023) + 1 } // #31
fn from_copy_31() int { return (int(copy31) & 1023) + 1 } // #31
const copy32 = u8(i8_a) // #32
const size32 = (int(u8(i8_a)) & 1023) + 1 // #32
const stored32 = (int(copy32) & 1023) + 1 // #32
fn value_32() int { return (int(u8(i8_a)) & 1023) + 1 } // #32
fn from_copy_32() int { return (int(copy32) & 1023) + 1 } // #32
const copy33 = u8(i8_b) // #33
const size33 = (int(u8(i8_b)) & 1023) + 1 // #33
const stored33 = (int(copy33) & 1023) + 1 // #33
fn value_33() int { return (int(u8(i8_b)) & 1023) + 1 } // #33
fn from_copy_33() int { return (int(copy33) & 1023) + 1 } // #33
const copy34 = u8(u8_a) // #34
const size34 = (int(u8(u8_a)) & 1023) + 1 // #34
const stored34 = (int(copy34) & 1023) + 1 // #34
fn value_34() int { return (int(u8(u8_a)) & 1023) + 1 } // #34
fn from_copy_34() int { return (int(copy34) & 1023) + 1 } // #34
const copy35 = u8(u8_b) // #35
const size35 = (int(u8(u8_b)) & 1023) + 1 // #35
const stored35 = (int(copy35) & 1023) + 1 // #35
fn value_35() int { return (int(u8(u8_b)) & 1023) + 1 } // #35
fn from_copy_35() int { return (int(copy35) & 1023) + 1 } // #35
const copy36 = u8(i16_a) // #36
const size36 = (int(u8(i16_a)) & 1023) + 1 // #36
const stored36 = (int(copy36) & 1023) + 1 // #36
fn value_36() int { return (int(u8(i16_a)) & 1023) + 1 } // #36
fn from_copy_36() int { return (int(copy36) & 1023) + 1 } // #36
const copy37 = u8(i16_b) // #37
const size37 = (int(u8(i16_b)) & 1023) + 1 // #37
const stored37 = (int(copy37) & 1023) + 1 // #37
fn value_37() int { return (int(u8(i16_b)) & 1023) + 1 } // #37
fn from_copy_37() int { return (int(copy37) & 1023) + 1 } // #37
const copy38 = u8(u16_a) // #38
const size38 = (int(u8(u16_a)) & 1023) + 1 // #38
const stored38 = (int(copy38) & 1023) + 1 // #38
fn value_38() int { return (int(u8(u16_a)) & 1023) + 1 } // #38
fn from_copy_38() int { return (int(copy38) & 1023) + 1 } // #38
const copy39 = u8(u16_b) // #39
const size39 = (int(u8(u16_b)) & 1023) + 1 // #39
const stored39 = (int(copy39) & 1023) + 1 // #39
fn value_39() int { return (int(u8(u16_b)) & 1023) + 1 } // #39
fn from_copy_39() int { return (int(copy39) & 1023) + 1 } // #39
const copy40 = u8(i32_a) // #40
const size40 = (int(u8(i32_a)) & 1023) + 1 // #40
const stored40 = (int(copy40) & 1023) + 1 // #40
fn value_40() int { return (int(u8(i32_a)) & 1023) + 1 } // #40
fn from_copy_40() int { return (int(copy40) & 1023) + 1 } // #40
const copy41 = u8(i32_b) // #41
const size41 = (int(u8(i32_b)) & 1023) + 1 // #41
const stored41 = (int(copy41) & 1023) + 1 // #41
fn value_41() int { return (int(u8(i32_b)) & 1023) + 1 } // #41
fn from_copy_41() int { return (int(copy41) & 1023) + 1 } // #41
const copy42 = u8(u32_a) // #42
const size42 = (int(u8(u32_a)) & 1023) + 1 // #42
const stored42 = (int(copy42) & 1023) + 1 // #42
fn value_42() int { return (int(u8(u32_a)) & 1023) + 1 } // #42
fn from_copy_42() int { return (int(copy42) & 1023) + 1 } // #42
const copy43 = u8(u32_b) // #43
const size43 = (int(u8(u32_b)) & 1023) + 1 // #43
const stored43 = (int(copy43) & 1023) + 1 // #43
fn value_43() int { return (int(u8(u32_b)) & 1023) + 1 } // #43
fn from_copy_43() int { return (int(copy43) & 1023) + 1 } // #43
const copy44 = u8(i64_a) // #44
const size44 = (int(u8(i64_a)) & 1023) + 1 // #44
const stored44 = (int(copy44) & 1023) + 1 // #44
fn value_44() int { return (int(u8(i64_a)) & 1023) + 1 } // #44
fn from_copy_44() int { return (int(copy44) & 1023) + 1 } // #44
const copy45 = u8(i64_b) // #45
const size45 = (int(u8(i64_b)) & 1023) + 1 // #45
const stored45 = (int(copy45) & 1023) + 1 // #45
fn value_45() int { return (int(u8(i64_b)) & 1023) + 1 } // #45
fn from_copy_45() int { return (int(copy45) & 1023) + 1 } // #45
const copy46 = u8(u64_a) // #46
const size46 = (int(u8(u64_a)) & 1023) + 1 // #46
const stored46 = (int(copy46) & 1023) + 1 // #46
fn value_46() int { return (int(u8(u64_a)) & 1023) + 1 } // #46
fn from_copy_46() int { return (int(copy46) & 1023) + 1 } // #46
const copy47 = u8(u64_b) // #47
const size47 = (int(u8(u64_b)) & 1023) + 1 // #47
const stored47 = (int(copy47) & 1023) + 1 // #47
fn value_47() int { return (int(u8(u64_b)) & 1023) + 1 } // #47
fn from_copy_47() int { return (int(copy47) & 1023) + 1 } // #47
const copy48 = u8(int_a) // #48
const size48 = (int(u8(int_a)) & 1023) + 1 // #48
const stored48 = (int(copy48) & 1023) + 1 // #48
fn value_48() int { return (int(u8(int_a)) & 1023) + 1 } // #48
fn from_copy_48() int { return (int(copy48) & 1023) + 1 } // #48
const copy49 = u8(int_b) // #49
const size49 = (int(u8(int_b)) & 1023) + 1 // #49
const stored49 = (int(copy49) & 1023) + 1 // #49
fn value_49() int { return (int(u8(int_b)) & 1023) + 1 } // #49
fn from_copy_49() int { return (int(copy49) & 1023) + 1 } // #49
const copy50 = u8(lit_a) // #50
const size50 = (int(u8(lit_a)) & 1023) + 1 // #50
const stored50 = (int(copy50) & 1023) + 1 // #50
fn value_50() int { return (int(u8(lit_a)) & 1023) + 1 } // #50
fn from_copy_50() int { return (int(copy50) & 1023) + 1 } // #50
const copy51 = u8(lit_b) // #51
const size51 = (int(u8(lit_b)) & 1023) + 1 // #51
const stored51 = (int(copy51) & 1023) + 1 // #51
fn value_51() int { return (int(u8(lit_b)) & 1023) + 1 } // #51
fn from_copy_51() int { return (int(copy51) & 1023) + 1 } // #51
const copy52 = u8(sum_a) // #52
const size52 = (int(u8(sum_a)) & 1023) + 1 // #52
const stored52 = (int(copy52) & 1023) + 1 // #52
fn value_52() int { return (int(u8(sum_a)) & 1023) + 1 } // #52
fn from_copy_52() int { return (int(copy52) & 1023) + 1 } // #52
const copy53 = u8(sum_b) // #53
const size53 = (int(u8(sum_b)) & 1023) + 1 // #53
const stored53 = (int(copy53) & 1023) + 1 // #53
fn value_53() int { return (int(u8(sum_b)) & 1023) + 1 } // #53
fn from_copy_53() int { return (int(copy53) & 1023) + 1 } // #53
const copy54 = u8(rune_a) // #54
const size54 = (int(u8(rune_a)) & 1023) + 1 // #54
const stored54 = (int(copy54) & 1023) + 1 // #54
fn value_54() int { return (int(u8(rune_a)) & 1023) + 1 } // #54
fn from_copy_54() int { return (int(copy54) & 1023) + 1 } // #54
const copy55 = u8(rune_b) // #55
const size55 = (int(u8(rune_b)) & 1023) + 1 // #55
const stored55 = (int(copy55) & 1023) + 1 // #55
fn value_55() int { return (int(u8(rune_b)) & 1023) + 1 } // #55
fn from_copy_55() int { return (int(copy55) & 1023) + 1 } // #55
const copy56 = u8(usize_a) // #56
const size56 = (int(u8(usize_a)) & 1023) + 1 // #56
const stored56 = (int(copy56) & 1023) + 1 // #56
fn value_56() int { return (int(u8(usize_a)) & 1023) + 1 } // #56
fn from_copy_56() int { return (int(copy56) & 1023) + 1 } // #56
const copy57 = u8(usize_b) // #57
const size57 = (int(u8(usize_b)) & 1023) + 1 // #57
const stored57 = (int(copy57) & 1023) + 1 // #57
fn value_57() int { return (int(u8(usize_b)) & 1023) + 1 } // #57
fn from_copy_57() int { return (int(copy57) & 1023) + 1 } // #57
const copy58 = u8(isize_a) // #58
const size58 = (int(u8(isize_a)) & 1023) + 1 // #58
const stored58 = (int(copy58) & 1023) + 1 // #58
fn value_58() int { return (int(u8(isize_a)) & 1023) + 1 } // #58
fn from_copy_58() int { return (int(copy58) & 1023) + 1 } // #58
const copy59 = u8(isize_b) // #59
const size59 = (int(u8(isize_b)) & 1023) + 1 // #59
const stored59 = (int(copy59) & 1023) + 1 // #59
fn value_59() int { return (int(u8(isize_b)) & 1023) + 1 } // #59
fn from_copy_59() int { return (int(copy59) & 1023) + 1 } // #59
const copy60 = u8(char_a) // #60
const size60 = (int(u8(char_a)) & 1023) + 1 // #60
const stored60 = (int(copy60) & 1023) + 1 // #60
fn value_60() int { return (int(u8(char_a)) & 1023) + 1 } // #60
fn from_copy_60() int { return (int(copy60) & 1023) + 1 } // #60
const copy61 = u8(char_b) // #61
const size61 = (int(u8(char_b)) & 1023) + 1 // #61
const stored61 = (int(copy61) & 1023) + 1 // #61
fn value_61() int { return (int(u8(char_b)) & 1023) + 1 } // #61
fn from_copy_61() int { return (int(copy61) & 1023) + 1 } // #61
const copy62 = u8(size_a) // #62
const size62 = (int(u8(size_a)) & 1023) + 1 // #62
const stored62 = (int(copy62) & 1023) + 1 // #62
fn value_62() int { return (int(u8(size_a)) & 1023) + 1 } // #62
fn from_copy_62() int { return (int(copy62) & 1023) + 1 } // #62
const copy63 = u8(size_b) // #63
const size63 = (int(u8(size_b)) & 1023) + 1 // #63
const stored63 = (int(copy63) & 1023) + 1 // #63
fn value_63() int { return (int(u8(size_b)) & 1023) + 1 } // #63
fn from_copy_63() int { return (int(copy63) & 1023) + 1 } // #63
const copy64 = i16(i8_a) // #64
const size64 = (int(i16(i8_a)) & 1023) + 1 // #64
const stored64 = (int(copy64) & 1023) + 1 // #64
fn value_64() int { return (int(i16(i8_a)) & 1023) + 1 } // #64
fn from_copy_64() int { return (int(copy64) & 1023) + 1 } // #64
const copy65 = i16(i8_b) // #65
const size65 = (int(i16(i8_b)) & 1023) + 1 // #65
const stored65 = (int(copy65) & 1023) + 1 // #65
fn value_65() int { return (int(i16(i8_b)) & 1023) + 1 } // #65
fn from_copy_65() int { return (int(copy65) & 1023) + 1 } // #65
const copy66 = i16(u8_a) // #66
const size66 = (int(i16(u8_a)) & 1023) + 1 // #66
const stored66 = (int(copy66) & 1023) + 1 // #66
fn value_66() int { return (int(i16(u8_a)) & 1023) + 1 } // #66
fn from_copy_66() int { return (int(copy66) & 1023) + 1 } // #66
const copy67 = i16(u8_b) // #67
const size67 = (int(i16(u8_b)) & 1023) + 1 // #67
const stored67 = (int(copy67) & 1023) + 1 // #67
fn value_67() int { return (int(i16(u8_b)) & 1023) + 1 } // #67
fn from_copy_67() int { return (int(copy67) & 1023) + 1 } // #67
const copy68 = i16(i16_a) // #68
const size68 = (int(i16(i16_a)) & 1023) + 1 // #68
const stored68 = (int(copy68) & 1023) + 1 // #68
fn value_68() int { return (int(i16(i16_a)) & 1023) + 1 } // #68
fn from_copy_68() int { return (int(copy68) & 1023) + 1 } // #68
const copy69 = i16(i16_b) // #69
const size69 = (int(i16(i16_b)) & 1023) + 1 // #69
const stored69 = (int(copy69) & 1023) + 1 // #69
fn value_69() int { return (int(i16(i16_b)) & 1023) + 1 } // #69
fn from_copy_69() int { return (int(copy69) & 1023) + 1 } // #69
const copy70 = i16(u16_a) // #70
const size70 = (int(i16(u16_a)) & 1023) + 1 // #70
const stored70 = (int(copy70) & 1023) + 1 // #70
fn value_70() int { return (int(i16(u16_a)) & 1023) + 1 } // #70
fn from_copy_70() int { return (int(copy70) & 1023) + 1 } // #70
const copy71 = i16(u16_b) // #71
const size71 = (int(i16(u16_b)) & 1023) + 1 // #71
const stored71 = (int(copy71) & 1023) + 1 // #71
fn value_71() int { return (int(i16(u16_b)) & 1023) + 1 } // #71
fn from_copy_71() int { return (int(copy71) & 1023) + 1 } // #71
const copy72 = i16(i32_a) // #72
const size72 = (int(i16(i32_a)) & 1023) + 1 // #72
const stored72 = (int(copy72) & 1023) + 1 // #72
fn value_72() int { return (int(i16(i32_a)) & 1023) + 1 } // #72
fn from_copy_72() int { return (int(copy72) & 1023) + 1 } // #72
const copy73 = i16(i32_b) // #73
const size73 = (int(i16(i32_b)) & 1023) + 1 // #73
const stored73 = (int(copy73) & 1023) + 1 // #73
fn value_73() int { return (int(i16(i32_b)) & 1023) + 1 } // #73
fn from_copy_73() int { return (int(copy73) & 1023) + 1 } // #73
const copy74 = i16(u32_a) // #74
const size74 = (int(i16(u32_a)) & 1023) + 1 // #74
const stored74 = (int(copy74) & 1023) + 1 // #74
fn value_74() int { return (int(i16(u32_a)) & 1023) + 1 } // #74
fn from_copy_74() int { return (int(copy74) & 1023) + 1 } // #74
const copy75 = i16(u32_b) // #75
const size75 = (int(i16(u32_b)) & 1023) + 1 // #75
const stored75 = (int(copy75) & 1023) + 1 // #75
fn value_75() int { return (int(i16(u32_b)) & 1023) + 1 } // #75
fn from_copy_75() int { return (int(copy75) & 1023) + 1 } // #75
const copy76 = i16(i64_a) // #76
const size76 = (int(i16(i64_a)) & 1023) + 1 // #76
const stored76 = (int(copy76) & 1023) + 1 // #76
fn value_76() int { return (int(i16(i64_a)) & 1023) + 1 } // #76
fn from_copy_76() int { return (int(copy76) & 1023) + 1 } // #76
const copy77 = i16(i64_b) // #77
const size77 = (int(i16(i64_b)) & 1023) + 1 // #77
const stored77 = (int(copy77) & 1023) + 1 // #77
fn value_77() int { return (int(i16(i64_b)) & 1023) + 1 } // #77
fn from_copy_77() int { return (int(copy77) & 1023) + 1 } // #77
const copy78 = i16(u64_a) // #78
const size78 = (int(i16(u64_a)) & 1023) + 1 // #78
const stored78 = (int(copy78) & 1023) + 1 // #78
fn value_78() int { return (int(i16(u64_a)) & 1023) + 1 } // #78
fn from_copy_78() int { return (int(copy78) & 1023) + 1 } // #78
const copy79 = i16(u64_b) // #79
const size79 = (int(i16(u64_b)) & 1023) + 1 // #79
const stored79 = (int(copy79) & 1023) + 1 // #79
fn value_79() int { return (int(i16(u64_b)) & 1023) + 1 } // #79
fn from_copy_79() int { return (int(copy79) & 1023) + 1 } // #79
const copy80 = i16(int_a) // #80
const size80 = (int(i16(int_a)) & 1023) + 1 // #80
const stored80 = (int(copy80) & 1023) + 1 // #80
fn value_80() int { return (int(i16(int_a)) & 1023) + 1 } // #80
fn from_copy_80() int { return (int(copy80) & 1023) + 1 } // #80
const copy81 = i16(int_b) // #81
const size81 = (int(i16(int_b)) & 1023) + 1 // #81
const stored81 = (int(copy81) & 1023) + 1 // #81
fn value_81() int { return (int(i16(int_b)) & 1023) + 1 } // #81
fn from_copy_81() int { return (int(copy81) & 1023) + 1 } // #81
const copy82 = i16(lit_a) // #82
const size82 = (int(i16(lit_a)) & 1023) + 1 // #82
const stored82 = (int(copy82) & 1023) + 1 // #82
fn value_82() int { return (int(i16(lit_a)) & 1023) + 1 } // #82
fn from_copy_82() int { return (int(copy82) & 1023) + 1 } // #82
const copy83 = i16(lit_b) // #83
const size83 = (int(i16(lit_b)) & 1023) + 1 // #83
const stored83 = (int(copy83) & 1023) + 1 // #83
fn value_83() int { return (int(i16(lit_b)) & 1023) + 1 } // #83
fn from_copy_83() int { return (int(copy83) & 1023) + 1 } // #83
const copy84 = i16(sum_a) // #84
const size84 = (int(i16(sum_a)) & 1023) + 1 // #84
const stored84 = (int(copy84) & 1023) + 1 // #84
fn value_84() int { return (int(i16(sum_a)) & 1023) + 1 } // #84
fn from_copy_84() int { return (int(copy84) & 1023) + 1 } // #84
const copy85 = i16(sum_b) // #85
const size85 = (int(i16(sum_b)) & 1023) + 1 // #85
const stored85 = (int(copy85) & 1023) + 1 // #85
fn value_85() int { return (int(i16(sum_b)) & 1023) + 1 } // #85
fn from_copy_85() int { return (int(copy85) & 1023) + 1 } // #85
const copy86 = i16(rune_a) // #86
const size86 = (int(i16(rune_a)) & 1023) + 1 // #86
const stored86 = (int(copy86) & 1023) + 1 // #86
fn value_86() int { return (int(i16(rune_a)) & 1023) + 1 } // #86
fn from_copy_86() int { return (int(copy86) & 1023) + 1 } // #86
const copy87 = i16(rune_b) // #87
const size87 = (int(i16(rune_b)) & 1023) + 1 // #87
const stored87 = (int(copy87) & 1023) + 1 // #87
fn value_87() int { return (int(i16(rune_b)) & 1023) + 1 } // #87
fn from_copy_87() int { return (int(copy87) & 1023) + 1 } // #87
const copy88 = i16(usize_a) // #88
const size88 = (int(i16(usize_a)) & 1023) + 1 // #88
const stored88 = (int(copy88) & 1023) + 1 // #88
fn value_88() int { return (int(i16(usize_a)) & 1023) + 1 } // #88
fn from_copy_88() int { return (int(copy88) & 1023) + 1 } // #88
const copy89 = i16(usize_b) // #89
const size89 = (int(i16(usize_b)) & 1023) + 1 // #89
const stored89 = (int(copy89) & 1023) + 1 // #89
fn value_89() int { return (int(i16(usize_b)) & 1023) + 1 } // #89
fn from_copy_89() int { return (int(copy89) & 1023) + 1 } // #89
const copy90 = i16(isize_a) // #90
const size90 = (int(i16(isize_a)) & 1023) + 1 // #90
const stored90 = (int(copy90) & 1023) + 1 // #90
fn value_90() int { return (int(i16(isize_a)) & 1023) + 1 } // #90
fn from_copy_90() int { return (int(copy90) & 1023) + 1 } // #90
const copy91 = i16(isize_b) // #91
const size91 = (int(i16(isize_b)) & 1023) + 1 // #91
const stored91 = (int(copy91) & 1023) + 1 // #91
fn value_91() int { return (int(i16(isize_b)) & 1023) + 1 } // #91
fn from_copy_91() int { return (int(copy91) & 1023) + 1 } // #91
const copy92 = i16(char_a) // #92
const size92 = (int(i16(char_a)) & 1023) + 1 // #92
const stored92 = (int(copy92) & 1023) + 1 // #92
fn value_92() int { return (int(i16(char_a)) & 1023) + 1 } // #92
fn from_copy_92() int { return (int(copy92) & 1023) + 1 } // #92
const copy93 = i16(char_b) // #93
const size93 = (int(i16(char_b)) & 1023) + 1 // #93
const stored93 = (int(copy93) & 1023) + 1 // #93
fn value_93() int { return (int(i16(char_b)) & 1023) + 1 } // #93
fn from_copy_93() int { return (int(copy93) & 1023) + 1 } // #93
const copy94 = i16(size_a) // #94
const size94 = (int(i16(size_a)) & 1023) + 1 // #94
const stored94 = (int(copy94) & 1023) + 1 // #94
fn value_94() int { return (int(i16(size_a)) & 1023) + 1 } // #94
fn from_copy_94() int { return (int(copy94) & 1023) + 1 } // #94
const copy95 = i16(size_b) // #95
const size95 = (int(i16(size_b)) & 1023) + 1 // #95
const stored95 = (int(copy95) & 1023) + 1 // #95
fn value_95() int { return (int(i16(size_b)) & 1023) + 1 } // #95
fn from_copy_95() int { return (int(copy95) & 1023) + 1 } // #95
const copy96 = u16(i8_a) // #96
const size96 = (int(u16(i8_a)) & 1023) + 1 // #96
const stored96 = (int(copy96) & 1023) + 1 // #96
fn value_96() int { return (int(u16(i8_a)) & 1023) + 1 } // #96
fn from_copy_96() int { return (int(copy96) & 1023) + 1 } // #96
const copy97 = u16(i8_b) // #97
const size97 = (int(u16(i8_b)) & 1023) + 1 // #97
const stored97 = (int(copy97) & 1023) + 1 // #97
fn value_97() int { return (int(u16(i8_b)) & 1023) + 1 } // #97
fn from_copy_97() int { return (int(copy97) & 1023) + 1 } // #97
const copy98 = u16(u8_a) // #98
const size98 = (int(u16(u8_a)) & 1023) + 1 // #98
const stored98 = (int(copy98) & 1023) + 1 // #98
fn value_98() int { return (int(u16(u8_a)) & 1023) + 1 } // #98
fn from_copy_98() int { return (int(copy98) & 1023) + 1 } // #98
const copy99 = u16(u8_b) // #99
const size99 = (int(u16(u8_b)) & 1023) + 1 // #99
const stored99 = (int(copy99) & 1023) + 1 // #99
fn value_99() int { return (int(u16(u8_b)) & 1023) + 1 } // #99
fn from_copy_99() int { return (int(copy99) & 1023) + 1 } // #99
const copy100 = u16(i16_a) // #100
const size100 = (int(u16(i16_a)) & 1023) + 1 // #100
const stored100 = (int(copy100) & 1023) + 1 // #100
fn value_100() int { return (int(u16(i16_a)) & 1023) + 1 } // #100
fn from_copy_100() int { return (int(copy100) & 1023) + 1 } // #100
const copy101 = u16(i16_b) // #101
const size101 = (int(u16(i16_b)) & 1023) + 1 // #101
const stored101 = (int(copy101) & 1023) + 1 // #101
fn value_101() int { return (int(u16(i16_b)) & 1023) + 1 } // #101
fn from_copy_101() int { return (int(copy101) & 1023) + 1 } // #101
const copy102 = u16(u16_a) // #102
const size102 = (int(u16(u16_a)) & 1023) + 1 // #102
const stored102 = (int(copy102) & 1023) + 1 // #102
fn value_102() int { return (int(u16(u16_a)) & 1023) + 1 } // #102
fn from_copy_102() int { return (int(copy102) & 1023) + 1 } // #102
const copy103 = u16(u16_b) // #103
const size103 = (int(u16(u16_b)) & 1023) + 1 // #103
const stored103 = (int(copy103) & 1023) + 1 // #103
fn value_103() int { return (int(u16(u16_b)) & 1023) + 1 } // #103
fn from_copy_103() int { return (int(copy103) & 1023) + 1 } // #103
const copy104 = u16(i32_a) // #104
const size104 = (int(u16(i32_a)) & 1023) + 1 // #104
const stored104 = (int(copy104) & 1023) + 1 // #104
fn value_104() int { return (int(u16(i32_a)) & 1023) + 1 } // #104
fn from_copy_104() int { return (int(copy104) & 1023) + 1 } // #104
const copy105 = u16(i32_b) // #105
const size105 = (int(u16(i32_b)) & 1023) + 1 // #105
const stored105 = (int(copy105) & 1023) + 1 // #105
fn value_105() int { return (int(u16(i32_b)) & 1023) + 1 } // #105
fn from_copy_105() int { return (int(copy105) & 1023) + 1 } // #105
const copy106 = u16(u32_a) // #106
const size106 = (int(u16(u32_a)) & 1023) + 1 // #106
const stored106 = (int(copy106) & 1023) + 1 // #106
fn value_106() int { return (int(u16(u32_a)) & 1023) + 1 } // #106
fn from_copy_106() int { return (int(copy106) & 1023) + 1 } // #106
const copy107 = u16(u32_b) // #107
const size107 = (int(u16(u32_b)) & 1023) + 1 // #107
const stored107 = (int(copy107) & 1023) + 1 // #107
fn value_107() int { return (int(u16(u32_b)) & 1023) + 1 } // #107
fn from_copy_107() int { return (int(copy107) & 1023) + 1 } // #107
const copy108 = u16(i64_a) // #108
const size108 = (int(u16(i64_a)) & 1023) + 1 // #108
const stored108 = (int(copy108) & 1023) + 1 // #108
fn value_108() int { return (int(u16(i64_a)) & 1023) + 1 } // #108
fn from_copy_108() int { return (int(copy108) & 1023) + 1 } // #108
const copy109 = u16(i64_b) // #109
const size109 = (int(u16(i64_b)) & 1023) + 1 // #109
const stored109 = (int(copy109) & 1023) + 1 // #109
fn value_109() int { return (int(u16(i64_b)) & 1023) + 1 } // #109
fn from_copy_109() int { return (int(copy109) & 1023) + 1 } // #109
const copy110 = u16(u64_a) // #110
const size110 = (int(u16(u64_a)) & 1023) + 1 // #110
const stored110 = (int(copy110) & 1023) + 1 // #110
fn value_110() int { return (int(u16(u64_a)) & 1023) + 1 } // #110
fn from_copy_110() int { return (int(copy110) & 1023) + 1 } // #110
const copy111 = u16(u64_b) // #111
const size111 = (int(u16(u64_b)) & 1023) + 1 // #111
const stored111 = (int(copy111) & 1023) + 1 // #111
fn value_111() int { return (int(u16(u64_b)) & 1023) + 1 } // #111
fn from_copy_111() int { return (int(copy111) & 1023) + 1 } // #111
const copy112 = u16(int_a) // #112
const size112 = (int(u16(int_a)) & 1023) + 1 // #112
const stored112 = (int(copy112) & 1023) + 1 // #112
fn value_112() int { return (int(u16(int_a)) & 1023) + 1 } // #112
fn from_copy_112() int { return (int(copy112) & 1023) + 1 } // #112
const copy113 = u16(int_b) // #113
const size113 = (int(u16(int_b)) & 1023) + 1 // #113
const stored113 = (int(copy113) & 1023) + 1 // #113
fn value_113() int { return (int(u16(int_b)) & 1023) + 1 } // #113
fn from_copy_113() int { return (int(copy113) & 1023) + 1 } // #113
const copy114 = u16(lit_a) // #114
const size114 = (int(u16(lit_a)) & 1023) + 1 // #114
const stored114 = (int(copy114) & 1023) + 1 // #114
fn value_114() int { return (int(u16(lit_a)) & 1023) + 1 } // #114
fn from_copy_114() int { return (int(copy114) & 1023) + 1 } // #114
const copy115 = u16(lit_b) // #115
const size115 = (int(u16(lit_b)) & 1023) + 1 // #115
const stored115 = (int(copy115) & 1023) + 1 // #115
fn value_115() int { return (int(u16(lit_b)) & 1023) + 1 } // #115
fn from_copy_115() int { return (int(copy115) & 1023) + 1 } // #115
const copy116 = u16(sum_a) // #116
const size116 = (int(u16(sum_a)) & 1023) + 1 // #116
const stored116 = (int(copy116) & 1023) + 1 // #116
fn value_116() int { return (int(u16(sum_a)) & 1023) + 1 } // #116
fn from_copy_116() int { return (int(copy116) & 1023) + 1 } // #116
const copy117 = u16(sum_b) // #117
const size117 = (int(u16(sum_b)) & 1023) + 1 // #117
const stored117 = (int(copy117) & 1023) + 1 // #117
fn value_117() int { return (int(u16(sum_b)) & 1023) + 1 } // #117
fn from_copy_117() int { return (int(copy117) & 1023) + 1 } // #117
const copy118 = u16(rune_a) // #118
const size118 = (int(u16(rune_a)) & 1023) + 1 // #118
const stored118 = (int(copy118) & 1023) + 1 // #118
fn value_118() int { return (int(u16(rune_a)) & 1023) + 1 } // #118
fn from_copy_118() int { return (int(copy118) & 1023) + 1 } // #118
const copy119 = u16(rune_b) // #119
const size119 = (int(u16(rune_b)) & 1023) + 1 // #119
const stored119 = (int(copy119) & 1023) + 1 // #119
fn value_119() int { return (int(u16(rune_b)) & 1023) + 1 } // #119
fn from_copy_119() int { return (int(copy119) & 1023) + 1 } // #119
const copy120 = u16(usize_a) // #120
const size120 = (int(u16(usize_a)) & 1023) + 1 // #120
const stored120 = (int(copy120) & 1023) + 1 // #120
fn value_120() int { return (int(u16(usize_a)) & 1023) + 1 } // #120
fn from_copy_120() int { return (int(copy120) & 1023) + 1 } // #120
const copy121 = u16(usize_b) // #121
const size121 = (int(u16(usize_b)) & 1023) + 1 // #121
const stored121 = (int(copy121) & 1023) + 1 // #121
fn value_121() int { return (int(u16(usize_b)) & 1023) + 1 } // #121
fn from_copy_121() int { return (int(copy121) & 1023) + 1 } // #121
const copy122 = u16(isize_a) // #122
const size122 = (int(u16(isize_a)) & 1023) + 1 // #122
const stored122 = (int(copy122) & 1023) + 1 // #122
fn value_122() int { return (int(u16(isize_a)) & 1023) + 1 } // #122
fn from_copy_122() int { return (int(copy122) & 1023) + 1 } // #122
const copy123 = u16(isize_b) // #123
const size123 = (int(u16(isize_b)) & 1023) + 1 // #123
const stored123 = (int(copy123) & 1023) + 1 // #123
fn value_123() int { return (int(u16(isize_b)) & 1023) + 1 } // #123
fn from_copy_123() int { return (int(copy123) & 1023) + 1 } // #123
const copy124 = u16(char_a) // #124
const size124 = (int(u16(char_a)) & 1023) + 1 // #124
const stored124 = (int(copy124) & 1023) + 1 // #124
fn value_124() int { return (int(u16(char_a)) & 1023) + 1 } // #124
fn from_copy_124() int { return (int(copy124) & 1023) + 1 } // #124
const copy125 = u16(char_b) // #125
const size125 = (int(u16(char_b)) & 1023) + 1 // #125
const stored125 = (int(copy125) & 1023) + 1 // #125
fn value_125() int { return (int(u16(char_b)) & 1023) + 1 } // #125
fn from_copy_125() int { return (int(copy125) & 1023) + 1 } // #125
const copy126 = u16(size_a) // #126
const size126 = (int(u16(size_a)) & 1023) + 1 // #126
const stored126 = (int(copy126) & 1023) + 1 // #126
fn value_126() int { return (int(u16(size_a)) & 1023) + 1 } // #126
fn from_copy_126() int { return (int(copy126) & 1023) + 1 } // #126
const copy127 = u16(size_b) // #127
const size127 = (int(u16(size_b)) & 1023) + 1 // #127
const stored127 = (int(copy127) & 1023) + 1 // #127
fn value_127() int { return (int(u16(size_b)) & 1023) + 1 } // #127
fn from_copy_127() int { return (int(copy127) & 1023) + 1 } // #127
const copy128 = i32(i8_a) // #128
const size128 = (int(i32(i8_a)) & 1023) + 1 // #128
const stored128 = (int(copy128) & 1023) + 1 // #128
fn value_128() int { return (int(i32(i8_a)) & 1023) + 1 } // #128
fn from_copy_128() int { return (int(copy128) & 1023) + 1 } // #128
const copy129 = i32(i8_b) // #129
const size129 = (int(i32(i8_b)) & 1023) + 1 // #129
const stored129 = (int(copy129) & 1023) + 1 // #129
fn value_129() int { return (int(i32(i8_b)) & 1023) + 1 } // #129
fn from_copy_129() int { return (int(copy129) & 1023) + 1 } // #129
const copy130 = i32(u8_a) // #130
const size130 = (int(i32(u8_a)) & 1023) + 1 // #130
const stored130 = (int(copy130) & 1023) + 1 // #130
fn value_130() int { return (int(i32(u8_a)) & 1023) + 1 } // #130
fn from_copy_130() int { return (int(copy130) & 1023) + 1 } // #130
const copy131 = i32(u8_b) // #131
const size131 = (int(i32(u8_b)) & 1023) + 1 // #131
const stored131 = (int(copy131) & 1023) + 1 // #131
fn value_131() int { return (int(i32(u8_b)) & 1023) + 1 } // #131
fn from_copy_131() int { return (int(copy131) & 1023) + 1 } // #131
const copy132 = i32(i16_a) // #132
const size132 = (int(i32(i16_a)) & 1023) + 1 // #132
const stored132 = (int(copy132) & 1023) + 1 // #132
fn value_132() int { return (int(i32(i16_a)) & 1023) + 1 } // #132
fn from_copy_132() int { return (int(copy132) & 1023) + 1 } // #132
const copy133 = i32(i16_b) // #133
const size133 = (int(i32(i16_b)) & 1023) + 1 // #133
const stored133 = (int(copy133) & 1023) + 1 // #133
fn value_133() int { return (int(i32(i16_b)) & 1023) + 1 } // #133
fn from_copy_133() int { return (int(copy133) & 1023) + 1 } // #133
const copy134 = i32(u16_a) // #134
const size134 = (int(i32(u16_a)) & 1023) + 1 // #134
const stored134 = (int(copy134) & 1023) + 1 // #134
fn value_134() int { return (int(i32(u16_a)) & 1023) + 1 } // #134
fn from_copy_134() int { return (int(copy134) & 1023) + 1 } // #134
const copy135 = i32(u16_b) // #135
const size135 = (int(i32(u16_b)) & 1023) + 1 // #135
const stored135 = (int(copy135) & 1023) + 1 // #135
fn value_135() int { return (int(i32(u16_b)) & 1023) + 1 } // #135
fn from_copy_135() int { return (int(copy135) & 1023) + 1 } // #135
const copy136 = i32(i32_a) // #136
const size136 = (int(i32(i32_a)) & 1023) + 1 // #136
const stored136 = (int(copy136) & 1023) + 1 // #136
fn value_136() int { return (int(i32(i32_a)) & 1023) + 1 } // #136
fn from_copy_136() int { return (int(copy136) & 1023) + 1 } // #136
const copy137 = i32(i32_b) // #137
const size137 = (int(i32(i32_b)) & 1023) + 1 // #137
const stored137 = (int(copy137) & 1023) + 1 // #137
fn value_137() int { return (int(i32(i32_b)) & 1023) + 1 } // #137
fn from_copy_137() int { return (int(copy137) & 1023) + 1 } // #137
const copy138 = i32(u32_a) // #138
const size138 = (int(i32(u32_a)) & 1023) + 1 // #138
const stored138 = (int(copy138) & 1023) + 1 // #138
fn value_138() int { return (int(i32(u32_a)) & 1023) + 1 } // #138
fn from_copy_138() int { return (int(copy138) & 1023) + 1 } // #138
const copy139 = i32(u32_b) // #139
const size139 = (int(i32(u32_b)) & 1023) + 1 // #139
const stored139 = (int(copy139) & 1023) + 1 // #139
fn value_139() int { return (int(i32(u32_b)) & 1023) + 1 } // #139
fn from_copy_139() int { return (int(copy139) & 1023) + 1 } // #139
const copy140 = i32(i64_a) // #140
const size140 = (int(i32(i64_a)) & 1023) + 1 // #140
const stored140 = (int(copy140) & 1023) + 1 // #140
fn value_140() int { return (int(i32(i64_a)) & 1023) + 1 } // #140
fn from_copy_140() int { return (int(copy140) & 1023) + 1 } // #140
const copy141 = i32(i64_b) // #141
const size141 = (int(i32(i64_b)) & 1023) + 1 // #141
const stored141 = (int(copy141) & 1023) + 1 // #141
fn value_141() int { return (int(i32(i64_b)) & 1023) + 1 } // #141
fn from_copy_141() int { return (int(copy141) & 1023) + 1 } // #141
const copy142 = i32(u64_a) // #142
const size142 = (int(i32(u64_a)) & 1023) + 1 // #142
const stored142 = (int(copy142) & 1023) + 1 // #142
fn value_142() int { return (int(i32(u64_a)) & 1023) + 1 } // #142
fn from_copy_142() int { return (int(copy142) & 1023) + 1 } // #142
const copy143 = i32(u64_b) // #143
const size143 = (int(i32(u64_b)) & 1023) + 1 // #143
const stored143 = (int(copy143) & 1023) + 1 // #143
fn value_143() int { return (int(i32(u64_b)) & 1023) + 1 } // #143
fn from_copy_143() int { return (int(copy143) & 1023) + 1 } // #143
const copy144 = i32(int_a) // #144
const size144 = (int(i32(int_a)) & 1023) + 1 // #144
const stored144 = (int(copy144) & 1023) + 1 // #144
fn value_144() int { return (int(i32(int_a)) & 1023) + 1 } // #144
fn from_copy_144() int { return (int(copy144) & 1023) + 1 } // #144
const copy145 = i32(int_b) // #145
const size145 = (int(i32(int_b)) & 1023) + 1 // #145
const stored145 = (int(copy145) & 1023) + 1 // #145
fn value_145() int { return (int(i32(int_b)) & 1023) + 1 } // #145
fn from_copy_145() int { return (int(copy145) & 1023) + 1 } // #145
const copy146 = i32(lit_a) // #146
const size146 = (int(i32(lit_a)) & 1023) + 1 // #146
const stored146 = (int(copy146) & 1023) + 1 // #146
fn value_146() int { return (int(i32(lit_a)) & 1023) + 1 } // #146
fn from_copy_146() int { return (int(copy146) & 1023) + 1 } // #146
const copy147 = i32(lit_b) // #147
const size147 = (int(i32(lit_b)) & 1023) + 1 // #147
const stored147 = (int(copy147) & 1023) + 1 // #147
fn value_147() int { return (int(i32(lit_b)) & 1023) + 1 } // #147
fn from_copy_147() int { return (int(copy147) & 1023) + 1 } // #147
const copy148 = i32(sum_a) // #148
const size148 = (int(i32(sum_a)) & 1023) + 1 // #148
const stored148 = (int(copy148) & 1023) + 1 // #148
fn value_148() int { return (int(i32(sum_a)) & 1023) + 1 } // #148
fn from_copy_148() int { return (int(copy148) & 1023) + 1 } // #148
const copy149 = i32(sum_b) // #149
const size149 = (int(i32(sum_b)) & 1023) + 1 // #149
const stored149 = (int(copy149) & 1023) + 1 // #149
fn value_149() int { return (int(i32(sum_b)) & 1023) + 1 } // #149
fn from_copy_149() int { return (int(copy149) & 1023) + 1 } // #149
const copy150 = i32(rune_a) // #150
const size150 = (int(i32(rune_a)) & 1023) + 1 // #150
const stored150 = (int(copy150) & 1023) + 1 // #150
fn value_150() int { return (int(i32(rune_a)) & 1023) + 1 } // #150
fn from_copy_150() int { return (int(copy150) & 1023) + 1 } // #150
const copy151 = i32(rune_b) // #151
const size151 = (int(i32(rune_b)) & 1023) + 1 // #151
const stored151 = (int(copy151) & 1023) + 1 // #151
fn value_151() int { return (int(i32(rune_b)) & 1023) + 1 } // #151
fn from_copy_151() int { return (int(copy151) & 1023) + 1 } // #151
const copy152 = i32(usize_a) // #152
const size152 = (int(i32(usize_a)) & 1023) + 1 // #152
const stored152 = (int(copy152) & 1023) + 1 // #152
fn value_152() int { return (int(i32(usize_a)) & 1023) + 1 } // #152
fn from_copy_152() int { return (int(copy152) & 1023) + 1 } // #152
const copy153 = i32(usize_b) // #153
const size153 = (int(i32(usize_b)) & 1023) + 1 // #153
const stored153 = (int(copy153) & 1023) + 1 // #153
fn value_153() int { return (int(i32(usize_b)) & 1023) + 1 } // #153
fn from_copy_153() int { return (int(copy153) & 1023) + 1 } // #153
const copy154 = i32(isize_a) // #154
const size154 = (int(i32(isize_a)) & 1023) + 1 // #154
const stored154 = (int(copy154) & 1023) + 1 // #154
fn value_154() int { return (int(i32(isize_a)) & 1023) + 1 } // #154
fn from_copy_154() int { return (int(copy154) & 1023) + 1 } // #154
const copy155 = i32(isize_b) // #155
const size155 = (int(i32(isize_b)) & 1023) + 1 // #155
const stored155 = (int(copy155) & 1023) + 1 // #155
fn value_155() int { return (int(i32(isize_b)) & 1023) + 1 } // #155
fn from_copy_155() int { return (int(copy155) & 1023) + 1 } // #155
const copy156 = i32(char_a) // #156
const size156 = (int(i32(char_a)) & 1023) + 1 // #156
const stored156 = (int(copy156) & 1023) + 1 // #156
fn value_156() int { return (int(i32(char_a)) & 1023) + 1 } // #156
fn from_copy_156() int { return (int(copy156) & 1023) + 1 } // #156
const copy157 = i32(char_b) // #157
const size157 = (int(i32(char_b)) & 1023) + 1 // #157
const stored157 = (int(copy157) & 1023) + 1 // #157
fn value_157() int { return (int(i32(char_b)) & 1023) + 1 } // #157
fn from_copy_157() int { return (int(copy157) & 1023) + 1 } // #157
const copy158 = i32(size_a) // #158
const size158 = (int(i32(size_a)) & 1023) + 1 // #158
const stored158 = (int(copy158) & 1023) + 1 // #158
fn value_158() int { return (int(i32(size_a)) & 1023) + 1 } // #158
fn from_copy_158() int { return (int(copy158) & 1023) + 1 } // #158
const copy159 = i32(size_b) // #159
const size159 = (int(i32(size_b)) & 1023) + 1 // #159
const stored159 = (int(copy159) & 1023) + 1 // #159
fn value_159() int { return (int(i32(size_b)) & 1023) + 1 } // #159
fn from_copy_159() int { return (int(copy159) & 1023) + 1 } // #159
const copy160 = u32(i8_a) // #160
const size160 = (int(u32(i8_a)) & 1023) + 1 // #160
const stored160 = (int(copy160) & 1023) + 1 // #160
fn value_160() int { return (int(u32(i8_a)) & 1023) + 1 } // #160
fn from_copy_160() int { return (int(copy160) & 1023) + 1 } // #160
const copy161 = u32(i8_b) // #161
const size161 = (int(u32(i8_b)) & 1023) + 1 // #161
const stored161 = (int(copy161) & 1023) + 1 // #161
fn value_161() int { return (int(u32(i8_b)) & 1023) + 1 } // #161
fn from_copy_161() int { return (int(copy161) & 1023) + 1 } // #161
const copy162 = u32(u8_a) // #162
const size162 = (int(u32(u8_a)) & 1023) + 1 // #162
const stored162 = (int(copy162) & 1023) + 1 // #162
fn value_162() int { return (int(u32(u8_a)) & 1023) + 1 } // #162
fn from_copy_162() int { return (int(copy162) & 1023) + 1 } // #162
const copy163 = u32(u8_b) // #163
const size163 = (int(u32(u8_b)) & 1023) + 1 // #163
const stored163 = (int(copy163) & 1023) + 1 // #163
fn value_163() int { return (int(u32(u8_b)) & 1023) + 1 } // #163
fn from_copy_163() int { return (int(copy163) & 1023) + 1 } // #163
const copy164 = u32(i16_a) // #164
const size164 = (int(u32(i16_a)) & 1023) + 1 // #164
const stored164 = (int(copy164) & 1023) + 1 // #164
fn value_164() int { return (int(u32(i16_a)) & 1023) + 1 } // #164
fn from_copy_164() int { return (int(copy164) & 1023) + 1 } // #164
const copy165 = u32(i16_b) // #165
const size165 = (int(u32(i16_b)) & 1023) + 1 // #165
const stored165 = (int(copy165) & 1023) + 1 // #165
fn value_165() int { return (int(u32(i16_b)) & 1023) + 1 } // #165
fn from_copy_165() int { return (int(copy165) & 1023) + 1 } // #165
const copy166 = u32(u16_a) // #166
const size166 = (int(u32(u16_a)) & 1023) + 1 // #166
const stored166 = (int(copy166) & 1023) + 1 // #166
fn value_166() int { return (int(u32(u16_a)) & 1023) + 1 } // #166
fn from_copy_166() int { return (int(copy166) & 1023) + 1 } // #166
const copy167 = u32(u16_b) // #167
const size167 = (int(u32(u16_b)) & 1023) + 1 // #167
const stored167 = (int(copy167) & 1023) + 1 // #167
fn value_167() int { return (int(u32(u16_b)) & 1023) + 1 } // #167
fn from_copy_167() int { return (int(copy167) & 1023) + 1 } // #167
const copy168 = u32(i32_a) // #168
const size168 = (int(u32(i32_a)) & 1023) + 1 // #168
const stored168 = (int(copy168) & 1023) + 1 // #168
fn value_168() int { return (int(u32(i32_a)) & 1023) + 1 } // #168
fn from_copy_168() int { return (int(copy168) & 1023) + 1 } // #168
const copy169 = u32(i32_b) // #169
const size169 = (int(u32(i32_b)) & 1023) + 1 // #169
const stored169 = (int(copy169) & 1023) + 1 // #169
fn value_169() int { return (int(u32(i32_b)) & 1023) + 1 } // #169
fn from_copy_169() int { return (int(copy169) & 1023) + 1 } // #169
const copy170 = u32(u32_a) // #170
const size170 = (int(u32(u32_a)) & 1023) + 1 // #170
const stored170 = (int(copy170) & 1023) + 1 // #170
fn value_170() int { return (int(u32(u32_a)) & 1023) + 1 } // #170
fn from_copy_170() int { return (int(copy170) & 1023) + 1 } // #170
const copy171 = u32(u32_b) // #171
const size171 = (int(u32(u32_b)) & 1023) + 1 // #171
const stored171 = (int(copy171) & 1023) + 1 // #171
fn value_171() int { return (int(u32(u32_b)) & 1023) + 1 } // #171
fn from_copy_171() int { return (int(copy171) & 1023) + 1 } // #171
const copy172 = u32(i64_a) // #172
const size172 = (int(u32(i64_a)) & 1023) + 1 // #172
const stored172 = (int(copy172) & 1023) + 1 // #172
fn value_172() int { return (int(u32(i64_a)) & 1023) + 1 } // #172
fn from_copy_172() int { return (int(copy172) & 1023) + 1 } // #172
const copy173 = u32(i64_b) // #173
const size173 = (int(u32(i64_b)) & 1023) + 1 // #173
const stored173 = (int(copy173) & 1023) + 1 // #173
fn value_173() int { return (int(u32(i64_b)) & 1023) + 1 } // #173
fn from_copy_173() int { return (int(copy173) & 1023) + 1 } // #173
const copy174 = u32(u64_a) // #174
const size174 = (int(u32(u64_a)) & 1023) + 1 // #174
const stored174 = (int(copy174) & 1023) + 1 // #174
fn value_174() int { return (int(u32(u64_a)) & 1023) + 1 } // #174
fn from_copy_174() int { return (int(copy174) & 1023) + 1 } // #174
const copy175 = u32(u64_b) // #175
const size175 = (int(u32(u64_b)) & 1023) + 1 // #175
const stored175 = (int(copy175) & 1023) + 1 // #175
fn value_175() int { return (int(u32(u64_b)) & 1023) + 1 } // #175
fn from_copy_175() int { return (int(copy175) & 1023) + 1 } // #175
const copy176 = u32(int_a) // #176
const size176 = (int(u32(int_a)) & 1023) + 1 // #176
const stored176 = (int(copy176) & 1023) + 1 // #176
fn value_176() int { return (int(u32(int_a)) & 1023) + 1 } // #176
fn from_copy_176() int { return (int(copy176) & 1023) + 1 } // #176
const copy177 = u32(int_b) // #177
const size177 = (int(u32(int_b)) & 1023) + 1 // #177
const stored177 = (int(copy177) & 1023) + 1 // #177
fn value_177() int { return (int(u32(int_b)) & 1023) + 1 } // #177
fn from_copy_177() int { return (int(copy177) & 1023) + 1 } // #177
const copy178 = u32(lit_a) // #178
const size178 = (int(u32(lit_a)) & 1023) + 1 // #178
const stored178 = (int(copy178) & 1023) + 1 // #178
fn value_178() int { return (int(u32(lit_a)) & 1023) + 1 } // #178
fn from_copy_178() int { return (int(copy178) & 1023) + 1 } // #178
const copy179 = u32(lit_b) // #179
const size179 = (int(u32(lit_b)) & 1023) + 1 // #179
const stored179 = (int(copy179) & 1023) + 1 // #179
fn value_179() int { return (int(u32(lit_b)) & 1023) + 1 } // #179
fn from_copy_179() int { return (int(copy179) & 1023) + 1 } // #179
const copy180 = u32(sum_a) // #180
const size180 = (int(u32(sum_a)) & 1023) + 1 // #180
const stored180 = (int(copy180) & 1023) + 1 // #180
fn value_180() int { return (int(u32(sum_a)) & 1023) + 1 } // #180
fn from_copy_180() int { return (int(copy180) & 1023) + 1 } // #180
const copy181 = u32(sum_b) // #181
const size181 = (int(u32(sum_b)) & 1023) + 1 // #181
const stored181 = (int(copy181) & 1023) + 1 // #181
fn value_181() int { return (int(u32(sum_b)) & 1023) + 1 } // #181
fn from_copy_181() int { return (int(copy181) & 1023) + 1 } // #181
const copy182 = u32(rune_a) // #182
const size182 = (int(u32(rune_a)) & 1023) + 1 // #182
const stored182 = (int(copy182) & 1023) + 1 // #182
fn value_182() int { return (int(u32(rune_a)) & 1023) + 1 } // #182
fn from_copy_182() int { return (int(copy182) & 1023) + 1 } // #182
const copy183 = u32(rune_b) // #183
const size183 = (int(u32(rune_b)) & 1023) + 1 // #183
const stored183 = (int(copy183) & 1023) + 1 // #183
fn value_183() int { return (int(u32(rune_b)) & 1023) + 1 } // #183
fn from_copy_183() int { return (int(copy183) & 1023) + 1 } // #183
const copy184 = u32(usize_a) // #184
const size184 = (int(u32(usize_a)) & 1023) + 1 // #184
const stored184 = (int(copy184) & 1023) + 1 // #184
fn value_184() int { return (int(u32(usize_a)) & 1023) + 1 } // #184
fn from_copy_184() int { return (int(copy184) & 1023) + 1 } // #184
const copy185 = u32(usize_b) // #185
const size185 = (int(u32(usize_b)) & 1023) + 1 // #185
const stored185 = (int(copy185) & 1023) + 1 // #185
fn value_185() int { return (int(u32(usize_b)) & 1023) + 1 } // #185
fn from_copy_185() int { return (int(copy185) & 1023) + 1 } // #185
const copy186 = u32(isize_a) // #186
const size186 = (int(u32(isize_a)) & 1023) + 1 // #186
const stored186 = (int(copy186) & 1023) + 1 // #186
fn value_186() int { return (int(u32(isize_a)) & 1023) + 1 } // #186
fn from_copy_186() int { return (int(copy186) & 1023) + 1 } // #186
const copy187 = u32(isize_b) // #187
const size187 = (int(u32(isize_b)) & 1023) + 1 // #187
const stored187 = (int(copy187) & 1023) + 1 // #187
fn value_187() int { return (int(u32(isize_b)) & 1023) + 1 } // #187
fn from_copy_187() int { return (int(copy187) & 1023) + 1 } // #187
const copy188 = u32(char_a) // #188
const size188 = (int(u32(char_a)) & 1023) + 1 // #188
const stored188 = (int(copy188) & 1023) + 1 // #188
fn value_188() int { return (int(u32(char_a)) & 1023) + 1 } // #188
fn from_copy_188() int { return (int(copy188) & 1023) + 1 } // #188
const copy189 = u32(char_b) // #189
const size189 = (int(u32(char_b)) & 1023) + 1 // #189
const stored189 = (int(copy189) & 1023) + 1 // #189
fn value_189() int { return (int(u32(char_b)) & 1023) + 1 } // #189
fn from_copy_189() int { return (int(copy189) & 1023) + 1 } // #189
const copy190 = u32(size_a) // #190
const size190 = (int(u32(size_a)) & 1023) + 1 // #190
const stored190 = (int(copy190) & 1023) + 1 // #190
fn value_190() int { return (int(u32(size_a)) & 1023) + 1 } // #190
fn from_copy_190() int { return (int(copy190) & 1023) + 1 } // #190
const copy191 = u32(size_b) // #191
const size191 = (int(u32(size_b)) & 1023) + 1 // #191
const stored191 = (int(copy191) & 1023) + 1 // #191
fn value_191() int { return (int(u32(size_b)) & 1023) + 1 } // #191
fn from_copy_191() int { return (int(copy191) & 1023) + 1 } // #191
const copy192 = i64(i8_a) // #192
const size192 = (int(i64(i8_a)) & 1023) + 1 // #192
const stored192 = (int(copy192) & 1023) + 1 // #192
fn value_192() int { return (int(i64(i8_a)) & 1023) + 1 } // #192
fn from_copy_192() int { return (int(copy192) & 1023) + 1 } // #192
const copy193 = i64(i8_b) // #193
const size193 = (int(i64(i8_b)) & 1023) + 1 // #193
const stored193 = (int(copy193) & 1023) + 1 // #193
fn value_193() int { return (int(i64(i8_b)) & 1023) + 1 } // #193
fn from_copy_193() int { return (int(copy193) & 1023) + 1 } // #193
const copy194 = i64(u8_a) // #194
const size194 = (int(i64(u8_a)) & 1023) + 1 // #194
const stored194 = (int(copy194) & 1023) + 1 // #194
fn value_194() int { return (int(i64(u8_a)) & 1023) + 1 } // #194
fn from_copy_194() int { return (int(copy194) & 1023) + 1 } // #194
const copy195 = i64(u8_b) // #195
const size195 = (int(i64(u8_b)) & 1023) + 1 // #195
const stored195 = (int(copy195) & 1023) + 1 // #195
fn value_195() int { return (int(i64(u8_b)) & 1023) + 1 } // #195
fn from_copy_195() int { return (int(copy195) & 1023) + 1 } // #195
const copy196 = i64(i16_a) // #196
const size196 = (int(i64(i16_a)) & 1023) + 1 // #196
const stored196 = (int(copy196) & 1023) + 1 // #196
fn value_196() int { return (int(i64(i16_a)) & 1023) + 1 } // #196
fn from_copy_196() int { return (int(copy196) & 1023) + 1 } // #196
const copy197 = i64(i16_b) // #197
const size197 = (int(i64(i16_b)) & 1023) + 1 // #197
const stored197 = (int(copy197) & 1023) + 1 // #197
fn value_197() int { return (int(i64(i16_b)) & 1023) + 1 } // #197
fn from_copy_197() int { return (int(copy197) & 1023) + 1 } // #197
const copy198 = i64(u16_a) // #198
const size198 = (int(i64(u16_a)) & 1023) + 1 // #198
const stored198 = (int(copy198) & 1023) + 1 // #198
fn value_198() int { return (int(i64(u16_a)) & 1023) + 1 } // #198
fn from_copy_198() int { return (int(copy198) & 1023) + 1 } // #198
const copy199 = i64(u16_b) // #199
const size199 = (int(i64(u16_b)) & 1023) + 1 // #199
const stored199 = (int(copy199) & 1023) + 1 // #199
fn value_199() int { return (int(i64(u16_b)) & 1023) + 1 } // #199
fn from_copy_199() int { return (int(copy199) & 1023) + 1 } // #199
const copy200 = i64(i32_a) // #200
const size200 = (int(i64(i32_a)) & 1023) + 1 // #200
const stored200 = (int(copy200) & 1023) + 1 // #200
fn value_200() int { return (int(i64(i32_a)) & 1023) + 1 } // #200
fn from_copy_200() int { return (int(copy200) & 1023) + 1 } // #200
const copy201 = i64(i32_b) // #201
const size201 = (int(i64(i32_b)) & 1023) + 1 // #201
const stored201 = (int(copy201) & 1023) + 1 // #201
fn value_201() int { return (int(i64(i32_b)) & 1023) + 1 } // #201
fn from_copy_201() int { return (int(copy201) & 1023) + 1 } // #201
const copy202 = i64(u32_a) // #202
const size202 = (int(i64(u32_a)) & 1023) + 1 // #202
const stored202 = (int(copy202) & 1023) + 1 // #202
fn value_202() int { return (int(i64(u32_a)) & 1023) + 1 } // #202
fn from_copy_202() int { return (int(copy202) & 1023) + 1 } // #202
const copy203 = i64(u32_b) // #203
const size203 = (int(i64(u32_b)) & 1023) + 1 // #203
const stored203 = (int(copy203) & 1023) + 1 // #203
fn value_203() int { return (int(i64(u32_b)) & 1023) + 1 } // #203
fn from_copy_203() int { return (int(copy203) & 1023) + 1 } // #203
const copy204 = i64(i64_a) // #204
const size204 = (int(i64(i64_a)) & 1023) + 1 // #204
const stored204 = (int(copy204) & 1023) + 1 // #204
fn value_204() int { return (int(i64(i64_a)) & 1023) + 1 } // #204
fn from_copy_204() int { return (int(copy204) & 1023) + 1 } // #204
const copy205 = i64(i64_b) // #205
const size205 = (int(i64(i64_b)) & 1023) + 1 // #205
const stored205 = (int(copy205) & 1023) + 1 // #205
fn value_205() int { return (int(i64(i64_b)) & 1023) + 1 } // #205
fn from_copy_205() int { return (int(copy205) & 1023) + 1 } // #205
const copy206 = i64(u64_a) // #206
const size206 = (int(i64(u64_a)) & 1023) + 1 // #206
const stored206 = (int(copy206) & 1023) + 1 // #206
fn value_206() int { return (int(i64(u64_a)) & 1023) + 1 } // #206
fn from_copy_206() int { return (int(copy206) & 1023) + 1 } // #206
const copy207 = i64(u64_b) // #207
const size207 = (int(i64(u64_b)) & 1023) + 1 // #207
const stored207 = (int(copy207) & 1023) + 1 // #207
fn value_207() int { return (int(i64(u64_b)) & 1023) + 1 } // #207
fn from_copy_207() int { return (int(copy207) & 1023) + 1 } // #207
const copy208 = i64(int_a) // #208
const size208 = (int(i64(int_a)) & 1023) + 1 // #208
const stored208 = (int(copy208) & 1023) + 1 // #208
fn value_208() int { return (int(i64(int_a)) & 1023) + 1 } // #208
fn from_copy_208() int { return (int(copy208) & 1023) + 1 } // #208
const copy209 = i64(int_b) // #209
const size209 = (int(i64(int_b)) & 1023) + 1 // #209
const stored209 = (int(copy209) & 1023) + 1 // #209
fn value_209() int { return (int(i64(int_b)) & 1023) + 1 } // #209
fn from_copy_209() int { return (int(copy209) & 1023) + 1 } // #209
const copy210 = i64(lit_a) // #210
const size210 = (int(i64(lit_a)) & 1023) + 1 // #210
const stored210 = (int(copy210) & 1023) + 1 // #210
fn value_210() int { return (int(i64(lit_a)) & 1023) + 1 } // #210
fn from_copy_210() int { return (int(copy210) & 1023) + 1 } // #210
const copy211 = i64(lit_b) // #211
const size211 = (int(i64(lit_b)) & 1023) + 1 // #211
const stored211 = (int(copy211) & 1023) + 1 // #211
fn value_211() int { return (int(i64(lit_b)) & 1023) + 1 } // #211
fn from_copy_211() int { return (int(copy211) & 1023) + 1 } // #211
const copy212 = i64(sum_a) // #212
const size212 = (int(i64(sum_a)) & 1023) + 1 // #212
const stored212 = (int(copy212) & 1023) + 1 // #212
fn value_212() int { return (int(i64(sum_a)) & 1023) + 1 } // #212
fn from_copy_212() int { return (int(copy212) & 1023) + 1 } // #212
const copy213 = i64(sum_b) // #213
const size213 = (int(i64(sum_b)) & 1023) + 1 // #213
const stored213 = (int(copy213) & 1023) + 1 // #213
fn value_213() int { return (int(i64(sum_b)) & 1023) + 1 } // #213
fn from_copy_213() int { return (int(copy213) & 1023) + 1 } // #213
const copy214 = i64(rune_a) // #214
const size214 = (int(i64(rune_a)) & 1023) + 1 // #214
const stored214 = (int(copy214) & 1023) + 1 // #214
fn value_214() int { return (int(i64(rune_a)) & 1023) + 1 } // #214
fn from_copy_214() int { return (int(copy214) & 1023) + 1 } // #214
const copy215 = i64(rune_b) // #215
const size215 = (int(i64(rune_b)) & 1023) + 1 // #215
const stored215 = (int(copy215) & 1023) + 1 // #215
fn value_215() int { return (int(i64(rune_b)) & 1023) + 1 } // #215
fn from_copy_215() int { return (int(copy215) & 1023) + 1 } // #215
const copy216 = i64(usize_a) // #216
const size216 = (int(i64(usize_a)) & 1023) + 1 // #216
const stored216 = (int(copy216) & 1023) + 1 // #216
fn value_216() int { return (int(i64(usize_a)) & 1023) + 1 } // #216
fn from_copy_216() int { return (int(copy216) & 1023) + 1 } // #216
const copy217 = i64(usize_b) // #217
const size217 = (int(i64(usize_b)) & 1023) + 1 // #217
const stored217 = (int(copy217) & 1023) + 1 // #217
fn value_217() int { return (int(i64(usize_b)) & 1023) + 1 } // #217
fn from_copy_217() int { return (int(copy217) & 1023) + 1 } // #217
const copy218 = i64(isize_a) // #218
const size218 = (int(i64(isize_a)) & 1023) + 1 // #218
const stored218 = (int(copy218) & 1023) + 1 // #218
fn value_218() int { return (int(i64(isize_a)) & 1023) + 1 } // #218
fn from_copy_218() int { return (int(copy218) & 1023) + 1 } // #218
const copy219 = i64(isize_b) // #219
const size219 = (int(i64(isize_b)) & 1023) + 1 // #219
const stored219 = (int(copy219) & 1023) + 1 // #219
fn value_219() int { return (int(i64(isize_b)) & 1023) + 1 } // #219
fn from_copy_219() int { return (int(copy219) & 1023) + 1 } // #219
const copy220 = i64(char_a) // #220
const size220 = (int(i64(char_a)) & 1023) + 1 // #220
const stored220 = (int(copy220) & 1023) + 1 // #220
fn value_220() int { return (int(i64(char_a)) & 1023) + 1 } // #220
fn from_copy_220() int { return (int(copy220) & 1023) + 1 } // #220
const copy221 = i64(char_b) // #221
const size221 = (int(i64(char_b)) & 1023) + 1 // #221
const stored221 = (int(copy221) & 1023) + 1 // #221
fn value_221() int { return (int(i64(char_b)) & 1023) + 1 } // #221
fn from_copy_221() int { return (int(copy221) & 1023) + 1 } // #221
const copy222 = i64(size_a) // #222
const size222 = (int(i64(size_a)) & 1023) + 1 // #222
const stored222 = (int(copy222) & 1023) + 1 // #222
fn value_222() int { return (int(i64(size_a)) & 1023) + 1 } // #222
fn from_copy_222() int { return (int(copy222) & 1023) + 1 } // #222
const copy223 = i64(size_b) // #223
const size223 = (int(i64(size_b)) & 1023) + 1 // #223
const stored223 = (int(copy223) & 1023) + 1 // #223
fn value_223() int { return (int(i64(size_b)) & 1023) + 1 } // #223
fn from_copy_223() int { return (int(copy223) & 1023) + 1 } // #223
const copy224 = u64(i8_a) // #224
const size224 = (int(u64(i8_a)) & 1023) + 1 // #224
const stored224 = (int(copy224) & 1023) + 1 // #224
fn value_224() int { return (int(u64(i8_a)) & 1023) + 1 } // #224
fn from_copy_224() int { return (int(copy224) & 1023) + 1 } // #224
const copy225 = u64(i8_b) // #225
const size225 = (int(u64(i8_b)) & 1023) + 1 // #225
const stored225 = (int(copy225) & 1023) + 1 // #225
fn value_225() int { return (int(u64(i8_b)) & 1023) + 1 } // #225
fn from_copy_225() int { return (int(copy225) & 1023) + 1 } // #225
const copy226 = u64(u8_a) // #226
const size226 = (int(u64(u8_a)) & 1023) + 1 // #226
const stored226 = (int(copy226) & 1023) + 1 // #226
fn value_226() int { return (int(u64(u8_a)) & 1023) + 1 } // #226
fn from_copy_226() int { return (int(copy226) & 1023) + 1 } // #226
const copy227 = u64(u8_b) // #227
const size227 = (int(u64(u8_b)) & 1023) + 1 // #227
const stored227 = (int(copy227) & 1023) + 1 // #227
fn value_227() int { return (int(u64(u8_b)) & 1023) + 1 } // #227
fn from_copy_227() int { return (int(copy227) & 1023) + 1 } // #227
const copy228 = u64(i16_a) // #228
const size228 = (int(u64(i16_a)) & 1023) + 1 // #228
const stored228 = (int(copy228) & 1023) + 1 // #228
fn value_228() int { return (int(u64(i16_a)) & 1023) + 1 } // #228
fn from_copy_228() int { return (int(copy228) & 1023) + 1 } // #228
const copy229 = u64(i16_b) // #229
const size229 = (int(u64(i16_b)) & 1023) + 1 // #229
const stored229 = (int(copy229) & 1023) + 1 // #229
fn value_229() int { return (int(u64(i16_b)) & 1023) + 1 } // #229
fn from_copy_229() int { return (int(copy229) & 1023) + 1 } // #229
const copy230 = u64(u16_a) // #230
const size230 = (int(u64(u16_a)) & 1023) + 1 // #230
const stored230 = (int(copy230) & 1023) + 1 // #230
fn value_230() int { return (int(u64(u16_a)) & 1023) + 1 } // #230
fn from_copy_230() int { return (int(copy230) & 1023) + 1 } // #230
const copy231 = u64(u16_b) // #231
const size231 = (int(u64(u16_b)) & 1023) + 1 // #231
const stored231 = (int(copy231) & 1023) + 1 // #231
fn value_231() int { return (int(u64(u16_b)) & 1023) + 1 } // #231
fn from_copy_231() int { return (int(copy231) & 1023) + 1 } // #231
const copy232 = u64(i32_a) // #232
const size232 = (int(u64(i32_a)) & 1023) + 1 // #232
const stored232 = (int(copy232) & 1023) + 1 // #232
fn value_232() int { return (int(u64(i32_a)) & 1023) + 1 } // #232
fn from_copy_232() int { return (int(copy232) & 1023) + 1 } // #232
const copy233 = u64(i32_b) // #233
const size233 = (int(u64(i32_b)) & 1023) + 1 // #233
const stored233 = (int(copy233) & 1023) + 1 // #233
fn value_233() int { return (int(u64(i32_b)) & 1023) + 1 } // #233
fn from_copy_233() int { return (int(copy233) & 1023) + 1 } // #233
const copy234 = u64(u32_a) // #234
const size234 = (int(u64(u32_a)) & 1023) + 1 // #234
const stored234 = (int(copy234) & 1023) + 1 // #234
fn value_234() int { return (int(u64(u32_a)) & 1023) + 1 } // #234
fn from_copy_234() int { return (int(copy234) & 1023) + 1 } // #234
const copy235 = u64(u32_b) // #235
const size235 = (int(u64(u32_b)) & 1023) + 1 // #235
const stored235 = (int(copy235) & 1023) + 1 // #235
fn value_235() int { return (int(u64(u32_b)) & 1023) + 1 } // #235
fn from_copy_235() int { return (int(copy235) & 1023) + 1 } // #235
const copy236 = u64(i64_a) // #236
const size236 = (int(u64(i64_a)) & 1023) + 1 // #236
const stored236 = (int(copy236) & 1023) + 1 // #236
fn value_236() int { return (int(u64(i64_a)) & 1023) + 1 } // #236
fn from_copy_236() int { return (int(copy236) & 1023) + 1 } // #236
const copy237 = u64(i64_b) // #237
const size237 = (int(u64(i64_b)) & 1023) + 1 // #237
const stored237 = (int(copy237) & 1023) + 1 // #237
fn value_237() int { return (int(u64(i64_b)) & 1023) + 1 } // #237
fn from_copy_237() int { return (int(copy237) & 1023) + 1 } // #237
const copy238 = u64(u64_a) // #238
const size238 = (int(u64(u64_a)) & 1023) + 1 // #238
const stored238 = (int(copy238) & 1023) + 1 // #238
fn value_238() int { return (int(u64(u64_a)) & 1023) + 1 } // #238
fn from_copy_238() int { return (int(copy238) & 1023) + 1 } // #238
const copy239 = u64(u64_b) // #239
const size239 = (int(u64(u64_b)) & 1023) + 1 // #239
const stored239 = (int(copy239) & 1023) + 1 // #239
fn value_239() int { return (int(u64(u64_b)) & 1023) + 1 } // #239
fn from_copy_239() int { return (int(copy239) & 1023) + 1 } // #239
const copy240 = u64(int_a) // #240
const size240 = (int(u64(int_a)) & 1023) + 1 // #240
const stored240 = (int(copy240) & 1023) + 1 // #240
fn value_240() int { return (int(u64(int_a)) & 1023) + 1 } // #240
fn from_copy_240() int { return (int(copy240) & 1023) + 1 } // #240
const copy241 = u64(int_b) // #241
const size241 = (int(u64(int_b)) & 1023) + 1 // #241
const stored241 = (int(copy241) & 1023) + 1 // #241
fn value_241() int { return (int(u64(int_b)) & 1023) + 1 } // #241
fn from_copy_241() int { return (int(copy241) & 1023) + 1 } // #241
const copy242 = u64(lit_a) // #242
const size242 = (int(u64(lit_a)) & 1023) + 1 // #242
const stored242 = (int(copy242) & 1023) + 1 // #242
fn value_242() int { return (int(u64(lit_a)) & 1023) + 1 } // #242
fn from_copy_242() int { return (int(copy242) & 1023) + 1 } // #242
const copy243 = u64(lit_b) // #243
const size243 = (int(u64(lit_b)) & 1023) + 1 // #243
const stored243 = (int(copy243) & 1023) + 1 // #243
fn value_243() int { return (int(u64(lit_b)) & 1023) + 1 } // #243
fn from_copy_243() int { return (int(copy243) & 1023) + 1 } // #243
const copy244 = u64(sum_a) // #244
const size244 = (int(u64(sum_a)) & 1023) + 1 // #244
const stored244 = (int(copy244) & 1023) + 1 // #244
fn value_244() int { return (int(u64(sum_a)) & 1023) + 1 } // #244
fn from_copy_244() int { return (int(copy244) & 1023) + 1 } // #244
const copy245 = u64(sum_b) // #245
const size245 = (int(u64(sum_b)) & 1023) + 1 // #245
const stored245 = (int(copy245) & 1023) + 1 // #245
fn value_245() int { return (int(u64(sum_b)) & 1023) + 1 } // #245
fn from_copy_245() int { return (int(copy245) & 1023) + 1 } // #245
const copy246 = u64(rune_a) // #246
const size246 = (int(u64(rune_a)) & 1023) + 1 // #246
const stored246 = (int(copy246) & 1023) + 1 // #246
fn value_246() int { return (int(u64(rune_a)) & 1023) + 1 } // #246
fn from_copy_246() int { return (int(copy246) & 1023) + 1 } // #246
const copy247 = u64(rune_b) // #247
const size247 = (int(u64(rune_b)) & 1023) + 1 // #247
const stored247 = (int(copy247) & 1023) + 1 // #247
fn value_247() int { return (int(u64(rune_b)) & 1023) + 1 } // #247
fn from_copy_247() int { return (int(copy247) & 1023) + 1 } // #247
const copy248 = u64(usize_a) // #248
const size248 = (int(u64(usize_a)) & 1023) + 1 // #248
const stored248 = (int(copy248) & 1023) + 1 // #248
fn value_248() int { return (int(u64(usize_a)) & 1023) + 1 } // #248
fn from_copy_248() int { return (int(copy248) & 1023) + 1 } // #248
const copy249 = u64(usize_b) // #249
const size249 = (int(u64(usize_b)) & 1023) + 1 // #249
const stored249 = (int(copy249) & 1023) + 1 // #249
fn value_249() int { return (int(u64(usize_b)) & 1023) + 1 } // #249
fn from_copy_249() int { return (int(copy249) & 1023) + 1 } // #249
const copy250 = u64(isize_a) // #250
const size250 = (int(u64(isize_a)) & 1023) + 1 // #250
const stored250 = (int(copy250) & 1023) + 1 // #250
fn value_250() int { return (int(u64(isize_a)) & 1023) + 1 } // #250
fn from_copy_250() int { return (int(copy250) & 1023) + 1 } // #250
const copy251 = u64(isize_b) // #251
const size251 = (int(u64(isize_b)) & 1023) + 1 // #251
const stored251 = (int(copy251) & 1023) + 1 // #251
fn value_251() int { return (int(u64(isize_b)) & 1023) + 1 } // #251
fn from_copy_251() int { return (int(copy251) & 1023) + 1 } // #251
const copy252 = u64(char_a) // #252
const size252 = (int(u64(char_a)) & 1023) + 1 // #252
const stored252 = (int(copy252) & 1023) + 1 // #252
fn value_252() int { return (int(u64(char_a)) & 1023) + 1 } // #252
fn from_copy_252() int { return (int(copy252) & 1023) + 1 } // #252
const copy253 = u64(char_b) // #253
const size253 = (int(u64(char_b)) & 1023) + 1 // #253
const stored253 = (int(copy253) & 1023) + 1 // #253
fn value_253() int { return (int(u64(char_b)) & 1023) + 1 } // #253
fn from_copy_253() int { return (int(copy253) & 1023) + 1 } // #253
const copy254 = u64(size_a) // #254
const size254 = (int(u64(size_a)) & 1023) + 1 // #254
const stored254 = (int(copy254) & 1023) + 1 // #254
fn value_254() int { return (int(u64(size_a)) & 1023) + 1 } // #254
fn from_copy_254() int { return (int(copy254) & 1023) + 1 } // #254
const copy255 = u64(size_b) // #255
const size255 = (int(u64(size_b)) & 1023) + 1 // #255
const stored255 = (int(copy255) & 1023) + 1 // #255
fn value_255() int { return (int(u64(size_b)) & 1023) + 1 } // #255
fn from_copy_255() int { return (int(copy255) & 1023) + 1 } // #255
const copy256 = int(i8_a) // #256
const size256 = (int(int(i8_a)) & 1023) + 1 // #256
const stored256 = (int(copy256) & 1023) + 1 // #256
fn value_256() int { return (int(int(i8_a)) & 1023) + 1 } // #256
fn from_copy_256() int { return (int(copy256) & 1023) + 1 } // #256
const copy257 = int(i8_b) // #257
const size257 = (int(int(i8_b)) & 1023) + 1 // #257
const stored257 = (int(copy257) & 1023) + 1 // #257
fn value_257() int { return (int(int(i8_b)) & 1023) + 1 } // #257
fn from_copy_257() int { return (int(copy257) & 1023) + 1 } // #257
const copy258 = int(u8_a) // #258
const size258 = (int(int(u8_a)) & 1023) + 1 // #258
const stored258 = (int(copy258) & 1023) + 1 // #258
fn value_258() int { return (int(int(u8_a)) & 1023) + 1 } // #258
fn from_copy_258() int { return (int(copy258) & 1023) + 1 } // #258
const copy259 = int(u8_b) // #259
const size259 = (int(int(u8_b)) & 1023) + 1 // #259
const stored259 = (int(copy259) & 1023) + 1 // #259
fn value_259() int { return (int(int(u8_b)) & 1023) + 1 } // #259
fn from_copy_259() int { return (int(copy259) & 1023) + 1 } // #259
const copy260 = int(i16_a) // #260
const size260 = (int(int(i16_a)) & 1023) + 1 // #260
const stored260 = (int(copy260) & 1023) + 1 // #260
fn value_260() int { return (int(int(i16_a)) & 1023) + 1 } // #260
fn from_copy_260() int { return (int(copy260) & 1023) + 1 } // #260
const copy261 = int(i16_b) // #261
const size261 = (int(int(i16_b)) & 1023) + 1 // #261
const stored261 = (int(copy261) & 1023) + 1 // #261
fn value_261() int { return (int(int(i16_b)) & 1023) + 1 } // #261
fn from_copy_261() int { return (int(copy261) & 1023) + 1 } // #261
const copy262 = int(u16_a) // #262
const size262 = (int(int(u16_a)) & 1023) + 1 // #262
const stored262 = (int(copy262) & 1023) + 1 // #262
fn value_262() int { return (int(int(u16_a)) & 1023) + 1 } // #262
fn from_copy_262() int { return (int(copy262) & 1023) + 1 } // #262
const copy263 = int(u16_b) // #263
const size263 = (int(int(u16_b)) & 1023) + 1 // #263
const stored263 = (int(copy263) & 1023) + 1 // #263
fn value_263() int { return (int(int(u16_b)) & 1023) + 1 } // #263
fn from_copy_263() int { return (int(copy263) & 1023) + 1 } // #263
const copy264 = int(i32_a) // #264
const size264 = (int(int(i32_a)) & 1023) + 1 // #264
const stored264 = (int(copy264) & 1023) + 1 // #264
fn value_264() int { return (int(int(i32_a)) & 1023) + 1 } // #264
fn from_copy_264() int { return (int(copy264) & 1023) + 1 } // #264
const copy265 = int(i32_b) // #265
const size265 = (int(int(i32_b)) & 1023) + 1 // #265
const stored265 = (int(copy265) & 1023) + 1 // #265
fn value_265() int { return (int(int(i32_b)) & 1023) + 1 } // #265
fn from_copy_265() int { return (int(copy265) & 1023) + 1 } // #265
const copy266 = int(u32_a) // #266
const size266 = (int(int(u32_a)) & 1023) + 1 // #266
const stored266 = (int(copy266) & 1023) + 1 // #266
fn value_266() int { return (int(int(u32_a)) & 1023) + 1 } // #266
fn from_copy_266() int { return (int(copy266) & 1023) + 1 } // #266
const copy267 = int(u32_b) // #267
const size267 = (int(int(u32_b)) & 1023) + 1 // #267
const stored267 = (int(copy267) & 1023) + 1 // #267
fn value_267() int { return (int(int(u32_b)) & 1023) + 1 } // #267
fn from_copy_267() int { return (int(copy267) & 1023) + 1 } // #267
const copy268 = int(i64_a) // #268
const size268 = (int(int(i64_a)) & 1023) + 1 // #268
const stored268 = (int(copy268) & 1023) + 1 // #268
fn value_268() int { return (int(int(i64_a)) & 1023) + 1 } // #268
fn from_copy_268() int { return (int(copy268) & 1023) + 1 } // #268
const copy269 = int(i64_b) // #269
const size269 = (int(int(i64_b)) & 1023) + 1 // #269
const stored269 = (int(copy269) & 1023) + 1 // #269
fn value_269() int { return (int(int(i64_b)) & 1023) + 1 } // #269
fn from_copy_269() int { return (int(copy269) & 1023) + 1 } // #269
const copy270 = int(u64_a) // #270
const size270 = (int(int(u64_a)) & 1023) + 1 // #270
const stored270 = (int(copy270) & 1023) + 1 // #270
fn value_270() int { return (int(int(u64_a)) & 1023) + 1 } // #270
fn from_copy_270() int { return (int(copy270) & 1023) + 1 } // #270
const copy271 = int(u64_b) // #271
const size271 = (int(int(u64_b)) & 1023) + 1 // #271
const stored271 = (int(copy271) & 1023) + 1 // #271
fn value_271() int { return (int(int(u64_b)) & 1023) + 1 } // #271
fn from_copy_271() int { return (int(copy271) & 1023) + 1 } // #271
const copy272 = int(int_a) // #272
const size272 = (int(int(int_a)) & 1023) + 1 // #272
const stored272 = (int(copy272) & 1023) + 1 // #272
fn value_272() int { return (int(int(int_a)) & 1023) + 1 } // #272
fn from_copy_272() int { return (int(copy272) & 1023) + 1 } // #272
const copy273 = int(int_b) // #273
const size273 = (int(int(int_b)) & 1023) + 1 // #273
const stored273 = (int(copy273) & 1023) + 1 // #273
fn value_273() int { return (int(int(int_b)) & 1023) + 1 } // #273
fn from_copy_273() int { return (int(copy273) & 1023) + 1 } // #273
const copy274 = int(lit_a) // #274
const size274 = (int(int(lit_a)) & 1023) + 1 // #274
const stored274 = (int(copy274) & 1023) + 1 // #274
fn value_274() int { return (int(int(lit_a)) & 1023) + 1 } // #274
fn from_copy_274() int { return (int(copy274) & 1023) + 1 } // #274
const copy275 = int(lit_b) // #275
const size275 = (int(int(lit_b)) & 1023) + 1 // #275
const stored275 = (int(copy275) & 1023) + 1 // #275
fn value_275() int { return (int(int(lit_b)) & 1023) + 1 } // #275
fn from_copy_275() int { return (int(copy275) & 1023) + 1 } // #275
const copy276 = int(sum_a) // #276
const size276 = (int(int(sum_a)) & 1023) + 1 // #276
const stored276 = (int(copy276) & 1023) + 1 // #276
fn value_276() int { return (int(int(sum_a)) & 1023) + 1 } // #276
fn from_copy_276() int { return (int(copy276) & 1023) + 1 } // #276
const copy277 = int(sum_b) // #277
const size277 = (int(int(sum_b)) & 1023) + 1 // #277
const stored277 = (int(copy277) & 1023) + 1 // #277
fn value_277() int { return (int(int(sum_b)) & 1023) + 1 } // #277
fn from_copy_277() int { return (int(copy277) & 1023) + 1 } // #277
const copy278 = int(rune_a) // #278
const size278 = (int(int(rune_a)) & 1023) + 1 // #278
const stored278 = (int(copy278) & 1023) + 1 // #278
fn value_278() int { return (int(int(rune_a)) & 1023) + 1 } // #278
fn from_copy_278() int { return (int(copy278) & 1023) + 1 } // #278
const copy279 = int(rune_b) // #279
const size279 = (int(int(rune_b)) & 1023) + 1 // #279
const stored279 = (int(copy279) & 1023) + 1 // #279
fn value_279() int { return (int(int(rune_b)) & 1023) + 1 } // #279
fn from_copy_279() int { return (int(copy279) & 1023) + 1 } // #279
const copy280 = int(usize_a) // #280
const size280 = (int(int(usize_a)) & 1023) + 1 // #280
const stored280 = (int(copy280) & 1023) + 1 // #280
fn value_280() int { return (int(int(usize_a)) & 1023) + 1 } // #280
fn from_copy_280() int { return (int(copy280) & 1023) + 1 } // #280
const copy281 = int(usize_b) // #281
const size281 = (int(int(usize_b)) & 1023) + 1 // #281
const stored281 = (int(copy281) & 1023) + 1 // #281
fn value_281() int { return (int(int(usize_b)) & 1023) + 1 } // #281
fn from_copy_281() int { return (int(copy281) & 1023) + 1 } // #281
const copy282 = int(isize_a) // #282
const size282 = (int(int(isize_a)) & 1023) + 1 // #282
const stored282 = (int(copy282) & 1023) + 1 // #282
fn value_282() int { return (int(int(isize_a)) & 1023) + 1 } // #282
fn from_copy_282() int { return (int(copy282) & 1023) + 1 } // #282
const copy283 = int(isize_b) // #283
const size283 = (int(int(isize_b)) & 1023) + 1 // #283
const stored283 = (int(copy283) & 1023) + 1 // #283
fn value_283() int { return (int(int(isize_b)) & 1023) + 1 } // #283
fn from_copy_283() int { return (int(copy283) & 1023) + 1 } // #283
const copy284 = int(char_a) // #284
const size284 = (int(int(char_a)) & 1023) + 1 // #284
const stored284 = (int(copy284) & 1023) + 1 // #284
fn value_284() int { return (int(int(char_a)) & 1023) + 1 } // #284
fn from_copy_284() int { return (int(copy284) & 1023) + 1 } // #284
const copy285 = int(char_b) // #285
const size285 = (int(int(char_b)) & 1023) + 1 // #285
const stored285 = (int(copy285) & 1023) + 1 // #285
fn value_285() int { return (int(int(char_b)) & 1023) + 1 } // #285
fn from_copy_285() int { return (int(copy285) & 1023) + 1 } // #285
const copy286 = int(size_a) // #286
const size286 = (int(int(size_a)) & 1023) + 1 // #286
const stored286 = (int(copy286) & 1023) + 1 // #286
fn value_286() int { return (int(int(size_a)) & 1023) + 1 } // #286
fn from_copy_286() int { return (int(copy286) & 1023) + 1 } // #286
const copy287 = int(size_b) // #287
const size287 = (int(int(size_b)) & 1023) + 1 // #287
const stored287 = (int(copy287) & 1023) + 1 // #287
fn value_287() int { return (int(int(size_b)) & 1023) + 1 } // #287
fn from_copy_287() int { return (int(copy287) & 1023) + 1 } // #287
const copy288 = rune(i8_a) // #288
const size288 = (int(rune(i8_a)) & 1023) + 1 // #288
const stored288 = (int(copy288) & 1023) + 1 // #288
fn value_288() int { return (int(rune(i8_a)) & 1023) + 1 } // #288
fn from_copy_288() int { return (int(copy288) & 1023) + 1 } // #288
const copy289 = rune(i8_b) // #289
const size289 = (int(rune(i8_b)) & 1023) + 1 // #289
const stored289 = (int(copy289) & 1023) + 1 // #289
fn value_289() int { return (int(rune(i8_b)) & 1023) + 1 } // #289
fn from_copy_289() int { return (int(copy289) & 1023) + 1 } // #289
const copy290 = rune(u8_a) // #290
const size290 = (int(rune(u8_a)) & 1023) + 1 // #290
const stored290 = (int(copy290) & 1023) + 1 // #290
fn value_290() int { return (int(rune(u8_a)) & 1023) + 1 } // #290
fn from_copy_290() int { return (int(copy290) & 1023) + 1 } // #290
const copy291 = rune(u8_b) // #291
const size291 = (int(rune(u8_b)) & 1023) + 1 // #291
const stored291 = (int(copy291) & 1023) + 1 // #291
fn value_291() int { return (int(rune(u8_b)) & 1023) + 1 } // #291
fn from_copy_291() int { return (int(copy291) & 1023) + 1 } // #291
const copy292 = rune(i16_a) // #292
const size292 = (int(rune(i16_a)) & 1023) + 1 // #292
const stored292 = (int(copy292) & 1023) + 1 // #292
fn value_292() int { return (int(rune(i16_a)) & 1023) + 1 } // #292
fn from_copy_292() int { return (int(copy292) & 1023) + 1 } // #292
const copy293 = rune(i16_b) // #293
const size293 = (int(rune(i16_b)) & 1023) + 1 // #293
const stored293 = (int(copy293) & 1023) + 1 // #293
fn value_293() int { return (int(rune(i16_b)) & 1023) + 1 } // #293
fn from_copy_293() int { return (int(copy293) & 1023) + 1 } // #293
const copy294 = rune(u16_a) // #294
const size294 = (int(rune(u16_a)) & 1023) + 1 // #294
const stored294 = (int(copy294) & 1023) + 1 // #294
fn value_294() int { return (int(rune(u16_a)) & 1023) + 1 } // #294
fn from_copy_294() int { return (int(copy294) & 1023) + 1 } // #294
const copy295 = rune(u16_b) // #295
const size295 = (int(rune(u16_b)) & 1023) + 1 // #295
const stored295 = (int(copy295) & 1023) + 1 // #295
fn value_295() int { return (int(rune(u16_b)) & 1023) + 1 } // #295
fn from_copy_295() int { return (int(copy295) & 1023) + 1 } // #295
const copy296 = rune(i32_a) // #296
const size296 = (int(rune(i32_a)) & 1023) + 1 // #296
const stored296 = (int(copy296) & 1023) + 1 // #296
fn value_296() int { return (int(rune(i32_a)) & 1023) + 1 } // #296
fn from_copy_296() int { return (int(copy296) & 1023) + 1 } // #296
const copy297 = rune(i32_b) // #297
const size297 = (int(rune(i32_b)) & 1023) + 1 // #297
const stored297 = (int(copy297) & 1023) + 1 // #297
fn value_297() int { return (int(rune(i32_b)) & 1023) + 1 } // #297
fn from_copy_297() int { return (int(copy297) & 1023) + 1 } // #297
const copy298 = rune(u32_a) // #298
const size298 = (int(rune(u32_a)) & 1023) + 1 // #298
const stored298 = (int(copy298) & 1023) + 1 // #298
fn value_298() int { return (int(rune(u32_a)) & 1023) + 1 } // #298
fn from_copy_298() int { return (int(copy298) & 1023) + 1 } // #298
const copy299 = rune(u32_b) // #299
const size299 = (int(rune(u32_b)) & 1023) + 1 // #299
const stored299 = (int(copy299) & 1023) + 1 // #299
fn value_299() int { return (int(rune(u32_b)) & 1023) + 1 } // #299
fn from_copy_299() int { return (int(copy299) & 1023) + 1 } // #299
const copy300 = rune(i64_a) // #300
const size300 = (int(rune(i64_a)) & 1023) + 1 // #300
const stored300 = (int(copy300) & 1023) + 1 // #300
fn value_300() int { return (int(rune(i64_a)) & 1023) + 1 } // #300
fn from_copy_300() int { return (int(copy300) & 1023) + 1 } // #300
const copy301 = rune(i64_b) // #301
const size301 = (int(rune(i64_b)) & 1023) + 1 // #301
const stored301 = (int(copy301) & 1023) + 1 // #301
fn value_301() int { return (int(rune(i64_b)) & 1023) + 1 } // #301
fn from_copy_301() int { return (int(copy301) & 1023) + 1 } // #301
const copy302 = rune(u64_a) // #302
const size302 = (int(rune(u64_a)) & 1023) + 1 // #302
const stored302 = (int(copy302) & 1023) + 1 // #302
fn value_302() int { return (int(rune(u64_a)) & 1023) + 1 } // #302
fn from_copy_302() int { return (int(copy302) & 1023) + 1 } // #302
const copy303 = rune(u64_b) // #303
const size303 = (int(rune(u64_b)) & 1023) + 1 // #303
const stored303 = (int(copy303) & 1023) + 1 // #303
fn value_303() int { return (int(rune(u64_b)) & 1023) + 1 } // #303
fn from_copy_303() int { return (int(copy303) & 1023) + 1 } // #303
const copy304 = rune(int_a) // #304
const size304 = (int(rune(int_a)) & 1023) + 1 // #304
const stored304 = (int(copy304) & 1023) + 1 // #304
fn value_304() int { return (int(rune(int_a)) & 1023) + 1 } // #304
fn from_copy_304() int { return (int(copy304) & 1023) + 1 } // #304
const copy305 = rune(int_b) // #305
const size305 = (int(rune(int_b)) & 1023) + 1 // #305
const stored305 = (int(copy305) & 1023) + 1 // #305
fn value_305() int { return (int(rune(int_b)) & 1023) + 1 } // #305
fn from_copy_305() int { return (int(copy305) & 1023) + 1 } // #305
const copy306 = rune(lit_a) // #306
const size306 = (int(rune(lit_a)) & 1023) + 1 // #306
const stored306 = (int(copy306) & 1023) + 1 // #306
fn value_306() int { return (int(rune(lit_a)) & 1023) + 1 } // #306
fn from_copy_306() int { return (int(copy306) & 1023) + 1 } // #306
const copy307 = rune(lit_b) // #307
const size307 = (int(rune(lit_b)) & 1023) + 1 // #307
const stored307 = (int(copy307) & 1023) + 1 // #307
fn value_307() int { return (int(rune(lit_b)) & 1023) + 1 } // #307
fn from_copy_307() int { return (int(copy307) & 1023) + 1 } // #307
const copy308 = rune(sum_a) // #308
const size308 = (int(rune(sum_a)) & 1023) + 1 // #308
const stored308 = (int(copy308) & 1023) + 1 // #308
fn value_308() int { return (int(rune(sum_a)) & 1023) + 1 } // #308
fn from_copy_308() int { return (int(copy308) & 1023) + 1 } // #308
const copy309 = rune(sum_b) // #309
const size309 = (int(rune(sum_b)) & 1023) + 1 // #309
const stored309 = (int(copy309) & 1023) + 1 // #309
fn value_309() int { return (int(rune(sum_b)) & 1023) + 1 } // #309
fn from_copy_309() int { return (int(copy309) & 1023) + 1 } // #309
const copy310 = rune(rune_a) // #310
const size310 = (int(rune(rune_a)) & 1023) + 1 // #310
const stored310 = (int(copy310) & 1023) + 1 // #310
fn value_310() int { return (int(rune(rune_a)) & 1023) + 1 } // #310
fn from_copy_310() int { return (int(copy310) & 1023) + 1 } // #310
const copy311 = rune(rune_b) // #311
const size311 = (int(rune(rune_b)) & 1023) + 1 // #311
const stored311 = (int(copy311) & 1023) + 1 // #311
fn value_311() int { return (int(rune(rune_b)) & 1023) + 1 } // #311
fn from_copy_311() int { return (int(copy311) & 1023) + 1 } // #311
const copy312 = rune(usize_a) // #312
const size312 = (int(rune(usize_a)) & 1023) + 1 // #312
const stored312 = (int(copy312) & 1023) + 1 // #312
fn value_312() int { return (int(rune(usize_a)) & 1023) + 1 } // #312
fn from_copy_312() int { return (int(copy312) & 1023) + 1 } // #312
const copy313 = rune(usize_b) // #313
const size313 = (int(rune(usize_b)) & 1023) + 1 // #313
const stored313 = (int(copy313) & 1023) + 1 // #313
fn value_313() int { return (int(rune(usize_b)) & 1023) + 1 } // #313
fn from_copy_313() int { return (int(copy313) & 1023) + 1 } // #313
const copy314 = rune(isize_a) // #314
const size314 = (int(rune(isize_a)) & 1023) + 1 // #314
const stored314 = (int(copy314) & 1023) + 1 // #314
fn value_314() int { return (int(rune(isize_a)) & 1023) + 1 } // #314
fn from_copy_314() int { return (int(copy314) & 1023) + 1 } // #314
const copy315 = rune(isize_b) // #315
const size315 = (int(rune(isize_b)) & 1023) + 1 // #315
const stored315 = (int(copy315) & 1023) + 1 // #315
fn value_315() int { return (int(rune(isize_b)) & 1023) + 1 } // #315
fn from_copy_315() int { return (int(copy315) & 1023) + 1 } // #315
const copy316 = rune(char_a) // #316
const size316 = (int(rune(char_a)) & 1023) + 1 // #316
const stored316 = (int(copy316) & 1023) + 1 // #316
fn value_316() int { return (int(rune(char_a)) & 1023) + 1 } // #316
fn from_copy_316() int { return (int(copy316) & 1023) + 1 } // #316
const copy317 = rune(char_b) // #317
const size317 = (int(rune(char_b)) & 1023) + 1 // #317
const stored317 = (int(copy317) & 1023) + 1 // #317
fn value_317() int { return (int(rune(char_b)) & 1023) + 1 } // #317
fn from_copy_317() int { return (int(copy317) & 1023) + 1 } // #317
const copy318 = rune(size_a) // #318
const size318 = (int(rune(size_a)) & 1023) + 1 // #318
const stored318 = (int(copy318) & 1023) + 1 // #318
fn value_318() int { return (int(rune(size_a)) & 1023) + 1 } // #318
fn from_copy_318() int { return (int(copy318) & 1023) + 1 } // #318
const copy319 = rune(size_b) // #319
const size319 = (int(rune(size_b)) & 1023) + 1 // #319
const stored319 = (int(copy319) & 1023) + 1 // #319
fn value_319() int { return (int(rune(size_b)) & 1023) + 1 } // #319
fn from_copy_319() int { return (int(copy319) & 1023) + 1 } // #319
const copy320 = usize(i8_a) // #320
const size320 = (int(usize(i8_a)) & 1023) + 1 // #320
const stored320 = (int(copy320) & 1023) + 1 // #320
fn value_320() int { return (int(usize(i8_a)) & 1023) + 1 } // #320
fn from_copy_320() int { return (int(copy320) & 1023) + 1 } // #320
const copy321 = usize(i8_b) // #321
const size321 = (int(usize(i8_b)) & 1023) + 1 // #321
const stored321 = (int(copy321) & 1023) + 1 // #321
fn value_321() int { return (int(usize(i8_b)) & 1023) + 1 } // #321
fn from_copy_321() int { return (int(copy321) & 1023) + 1 } // #321
const copy322 = usize(u8_a) // #322
const size322 = (int(usize(u8_a)) & 1023) + 1 // #322
const stored322 = (int(copy322) & 1023) + 1 // #322
fn value_322() int { return (int(usize(u8_a)) & 1023) + 1 } // #322
fn from_copy_322() int { return (int(copy322) & 1023) + 1 } // #322
const copy323 = usize(u8_b) // #323
const size323 = (int(usize(u8_b)) & 1023) + 1 // #323
const stored323 = (int(copy323) & 1023) + 1 // #323
fn value_323() int { return (int(usize(u8_b)) & 1023) + 1 } // #323
fn from_copy_323() int { return (int(copy323) & 1023) + 1 } // #323
const copy324 = usize(i16_a) // #324
const size324 = (int(usize(i16_a)) & 1023) + 1 // #324
const stored324 = (int(copy324) & 1023) + 1 // #324
fn value_324() int { return (int(usize(i16_a)) & 1023) + 1 } // #324
fn from_copy_324() int { return (int(copy324) & 1023) + 1 } // #324
const copy325 = usize(i16_b) // #325
const size325 = (int(usize(i16_b)) & 1023) + 1 // #325
const stored325 = (int(copy325) & 1023) + 1 // #325
fn value_325() int { return (int(usize(i16_b)) & 1023) + 1 } // #325
fn from_copy_325() int { return (int(copy325) & 1023) + 1 } // #325
const copy326 = usize(u16_a) // #326
const size326 = (int(usize(u16_a)) & 1023) + 1 // #326
const stored326 = (int(copy326) & 1023) + 1 // #326
fn value_326() int { return (int(usize(u16_a)) & 1023) + 1 } // #326
fn from_copy_326() int { return (int(copy326) & 1023) + 1 } // #326
const copy327 = usize(u16_b) // #327
const size327 = (int(usize(u16_b)) & 1023) + 1 // #327
const stored327 = (int(copy327) & 1023) + 1 // #327
fn value_327() int { return (int(usize(u16_b)) & 1023) + 1 } // #327
fn from_copy_327() int { return (int(copy327) & 1023) + 1 } // #327
const copy328 = usize(i32_a) // #328
const size328 = (int(usize(i32_a)) & 1023) + 1 // #328
const stored328 = (int(copy328) & 1023) + 1 // #328
fn value_328() int { return (int(usize(i32_a)) & 1023) + 1 } // #328
fn from_copy_328() int { return (int(copy328) & 1023) + 1 } // #328
const copy329 = usize(i32_b) // #329
const size329 = (int(usize(i32_b)) & 1023) + 1 // #329
const stored329 = (int(copy329) & 1023) + 1 // #329
fn value_329() int { return (int(usize(i32_b)) & 1023) + 1 } // #329
fn from_copy_329() int { return (int(copy329) & 1023) + 1 } // #329
const copy330 = usize(u32_a) // #330
const size330 = (int(usize(u32_a)) & 1023) + 1 // #330
const stored330 = (int(copy330) & 1023) + 1 // #330
fn value_330() int { return (int(usize(u32_a)) & 1023) + 1 } // #330
fn from_copy_330() int { return (int(copy330) & 1023) + 1 } // #330
const copy331 = usize(u32_b) // #331
const size331 = (int(usize(u32_b)) & 1023) + 1 // #331
const stored331 = (int(copy331) & 1023) + 1 // #331
fn value_331() int { return (int(usize(u32_b)) & 1023) + 1 } // #331
fn from_copy_331() int { return (int(copy331) & 1023) + 1 } // #331
const copy332 = usize(i64_a) // #332
const size332 = (int(usize(i64_a)) & 1023) + 1 // #332
const stored332 = (int(copy332) & 1023) + 1 // #332
fn value_332() int { return (int(usize(i64_a)) & 1023) + 1 } // #332
fn from_copy_332() int { return (int(copy332) & 1023) + 1 } // #332
const copy333 = usize(i64_b) // #333
const size333 = (int(usize(i64_b)) & 1023) + 1 // #333
const stored333 = (int(copy333) & 1023) + 1 // #333
fn value_333() int { return (int(usize(i64_b)) & 1023) + 1 } // #333
fn from_copy_333() int { return (int(copy333) & 1023) + 1 } // #333
const copy334 = usize(u64_a) // #334
const size334 = (int(usize(u64_a)) & 1023) + 1 // #334
const stored334 = (int(copy334) & 1023) + 1 // #334
fn value_334() int { return (int(usize(u64_a)) & 1023) + 1 } // #334
fn from_copy_334() int { return (int(copy334) & 1023) + 1 } // #334
const copy335 = usize(u64_b) // #335
const size335 = (int(usize(u64_b)) & 1023) + 1 // #335
const stored335 = (int(copy335) & 1023) + 1 // #335
fn value_335() int { return (int(usize(u64_b)) & 1023) + 1 } // #335
fn from_copy_335() int { return (int(copy335) & 1023) + 1 } // #335
const copy336 = usize(int_a) // #336
const size336 = (int(usize(int_a)) & 1023) + 1 // #336
const stored336 = (int(copy336) & 1023) + 1 // #336
fn value_336() int { return (int(usize(int_a)) & 1023) + 1 } // #336
fn from_copy_336() int { return (int(copy336) & 1023) + 1 } // #336
const copy337 = usize(int_b) // #337
const size337 = (int(usize(int_b)) & 1023) + 1 // #337
const stored337 = (int(copy337) & 1023) + 1 // #337
fn value_337() int { return (int(usize(int_b)) & 1023) + 1 } // #337
fn from_copy_337() int { return (int(copy337) & 1023) + 1 } // #337
const copy338 = usize(lit_a) // #338
const size338 = (int(usize(lit_a)) & 1023) + 1 // #338
const stored338 = (int(copy338) & 1023) + 1 // #338
fn value_338() int { return (int(usize(lit_a)) & 1023) + 1 } // #338
fn from_copy_338() int { return (int(copy338) & 1023) + 1 } // #338
const copy339 = usize(lit_b) // #339
const size339 = (int(usize(lit_b)) & 1023) + 1 // #339
const stored339 = (int(copy339) & 1023) + 1 // #339
fn value_339() int { return (int(usize(lit_b)) & 1023) + 1 } // #339
fn from_copy_339() int { return (int(copy339) & 1023) + 1 } // #339
const copy340 = usize(sum_a) // #340
const size340 = (int(usize(sum_a)) & 1023) + 1 // #340
const stored340 = (int(copy340) & 1023) + 1 // #340
fn value_340() int { return (int(usize(sum_a)) & 1023) + 1 } // #340
fn from_copy_340() int { return (int(copy340) & 1023) + 1 } // #340
const copy341 = usize(sum_b) // #341
const size341 = (int(usize(sum_b)) & 1023) + 1 // #341
const stored341 = (int(copy341) & 1023) + 1 // #341
fn value_341() int { return (int(usize(sum_b)) & 1023) + 1 } // #341
fn from_copy_341() int { return (int(copy341) & 1023) + 1 } // #341
const copy342 = usize(rune_a) // #342
const size342 = (int(usize(rune_a)) & 1023) + 1 // #342
const stored342 = (int(copy342) & 1023) + 1 // #342
fn value_342() int { return (int(usize(rune_a)) & 1023) + 1 } // #342
fn from_copy_342() int { return (int(copy342) & 1023) + 1 } // #342
const copy343 = usize(rune_b) // #343
const size343 = (int(usize(rune_b)) & 1023) + 1 // #343
const stored343 = (int(copy343) & 1023) + 1 // #343
fn value_343() int { return (int(usize(rune_b)) & 1023) + 1 } // #343
fn from_copy_343() int { return (int(copy343) & 1023) + 1 } // #343
const copy344 = usize(usize_a) // #344
const size344 = (int(usize(usize_a)) & 1023) + 1 // #344
const stored344 = (int(copy344) & 1023) + 1 // #344
fn value_344() int { return (int(usize(usize_a)) & 1023) + 1 } // #344
fn from_copy_344() int { return (int(copy344) & 1023) + 1 } // #344
const copy345 = usize(usize_b) // #345
const size345 = (int(usize(usize_b)) & 1023) + 1 // #345
const stored345 = (int(copy345) & 1023) + 1 // #345
fn value_345() int { return (int(usize(usize_b)) & 1023) + 1 } // #345
fn from_copy_345() int { return (int(copy345) & 1023) + 1 } // #345
const copy346 = usize(isize_a) // #346
const size346 = (int(usize(isize_a)) & 1023) + 1 // #346
const stored346 = (int(copy346) & 1023) + 1 // #346
fn value_346() int { return (int(usize(isize_a)) & 1023) + 1 } // #346
fn from_copy_346() int { return (int(copy346) & 1023) + 1 } // #346
const copy347 = usize(isize_b) // #347
const size347 = (int(usize(isize_b)) & 1023) + 1 // #347
const stored347 = (int(copy347) & 1023) + 1 // #347
fn value_347() int { return (int(usize(isize_b)) & 1023) + 1 } // #347
fn from_copy_347() int { return (int(copy347) & 1023) + 1 } // #347
const copy348 = usize(char_a) // #348
const size348 = (int(usize(char_a)) & 1023) + 1 // #348
const stored348 = (int(copy348) & 1023) + 1 // #348
fn value_348() int { return (int(usize(char_a)) & 1023) + 1 } // #348
fn from_copy_348() int { return (int(copy348) & 1023) + 1 } // #348
const copy349 = usize(char_b) // #349
const size349 = (int(usize(char_b)) & 1023) + 1 // #349
const stored349 = (int(copy349) & 1023) + 1 // #349
fn value_349() int { return (int(usize(char_b)) & 1023) + 1 } // #349
fn from_copy_349() int { return (int(copy349) & 1023) + 1 } // #349
const copy350 = usize(size_a) // #350
const size350 = (int(usize(size_a)) & 1023) + 1 // #350
const stored350 = (int(copy350) & 1023) + 1 // #350
fn value_350() int { return (int(usize(size_a)) & 1023) + 1 } // #350
fn from_copy_350() int { return (int(copy350) & 1023) + 1 } // #350
const copy351 = usize(size_b) // #351
const size351 = (int(usize(size_b)) & 1023) + 1 // #351
const stored351 = (int(copy351) & 1023) + 1 // #351
fn value_351() int { return (int(usize(size_b)) & 1023) + 1 } // #351
fn from_copy_351() int { return (int(copy351) & 1023) + 1 } // #351
const copy352 = isize(i8_a) // #352
const size352 = (int(isize(i8_a)) & 1023) + 1 // #352
const stored352 = (int(copy352) & 1023) + 1 // #352
fn value_352() int { return (int(isize(i8_a)) & 1023) + 1 } // #352
fn from_copy_352() int { return (int(copy352) & 1023) + 1 } // #352
const copy353 = isize(i8_b) // #353
const size353 = (int(isize(i8_b)) & 1023) + 1 // #353
const stored353 = (int(copy353) & 1023) + 1 // #353
fn value_353() int { return (int(isize(i8_b)) & 1023) + 1 } // #353
fn from_copy_353() int { return (int(copy353) & 1023) + 1 } // #353
const copy354 = isize(u8_a) // #354
const size354 = (int(isize(u8_a)) & 1023) + 1 // #354
const stored354 = (int(copy354) & 1023) + 1 // #354
fn value_354() int { return (int(isize(u8_a)) & 1023) + 1 } // #354
fn from_copy_354() int { return (int(copy354) & 1023) + 1 } // #354
const copy355 = isize(u8_b) // #355
const size355 = (int(isize(u8_b)) & 1023) + 1 // #355
const stored355 = (int(copy355) & 1023) + 1 // #355
fn value_355() int { return (int(isize(u8_b)) & 1023) + 1 } // #355
fn from_copy_355() int { return (int(copy355) & 1023) + 1 } // #355
const copy356 = isize(i16_a) // #356
const size356 = (int(isize(i16_a)) & 1023) + 1 // #356
const stored356 = (int(copy356) & 1023) + 1 // #356
fn value_356() int { return (int(isize(i16_a)) & 1023) + 1 } // #356
fn from_copy_356() int { return (int(copy356) & 1023) + 1 } // #356
const copy357 = isize(i16_b) // #357
const size357 = (int(isize(i16_b)) & 1023) + 1 // #357
const stored357 = (int(copy357) & 1023) + 1 // #357
fn value_357() int { return (int(isize(i16_b)) & 1023) + 1 } // #357
fn from_copy_357() int { return (int(copy357) & 1023) + 1 } // #357
const copy358 = isize(u16_a) // #358
const size358 = (int(isize(u16_a)) & 1023) + 1 // #358
const stored358 = (int(copy358) & 1023) + 1 // #358
fn value_358() int { return (int(isize(u16_a)) & 1023) + 1 } // #358
fn from_copy_358() int { return (int(copy358) & 1023) + 1 } // #358
const copy359 = isize(u16_b) // #359
const size359 = (int(isize(u16_b)) & 1023) + 1 // #359
const stored359 = (int(copy359) & 1023) + 1 // #359
fn value_359() int { return (int(isize(u16_b)) & 1023) + 1 } // #359
fn from_copy_359() int { return (int(copy359) & 1023) + 1 } // #359
const copy360 = isize(i32_a) // #360
const size360 = (int(isize(i32_a)) & 1023) + 1 // #360
const stored360 = (int(copy360) & 1023) + 1 // #360
fn value_360() int { return (int(isize(i32_a)) & 1023) + 1 } // #360
fn from_copy_360() int { return (int(copy360) & 1023) + 1 } // #360
const copy361 = isize(i32_b) // #361
const size361 = (int(isize(i32_b)) & 1023) + 1 // #361
const stored361 = (int(copy361) & 1023) + 1 // #361
fn value_361() int { return (int(isize(i32_b)) & 1023) + 1 } // #361
fn from_copy_361() int { return (int(copy361) & 1023) + 1 } // #361
const copy362 = isize(u32_a) // #362
const size362 = (int(isize(u32_a)) & 1023) + 1 // #362
const stored362 = (int(copy362) & 1023) + 1 // #362
fn value_362() int { return (int(isize(u32_a)) & 1023) + 1 } // #362
fn from_copy_362() int { return (int(copy362) & 1023) + 1 } // #362
const copy363 = isize(u32_b) // #363
const size363 = (int(isize(u32_b)) & 1023) + 1 // #363
const stored363 = (int(copy363) & 1023) + 1 // #363
fn value_363() int { return (int(isize(u32_b)) & 1023) + 1 } // #363
fn from_copy_363() int { return (int(copy363) & 1023) + 1 } // #363
const copy364 = isize(i64_a) // #364
const size364 = (int(isize(i64_a)) & 1023) + 1 // #364
const stored364 = (int(copy364) & 1023) + 1 // #364
fn value_364() int { return (int(isize(i64_a)) & 1023) + 1 } // #364
fn from_copy_364() int { return (int(copy364) & 1023) + 1 } // #364
const copy365 = isize(i64_b) // #365
const size365 = (int(isize(i64_b)) & 1023) + 1 // #365
const stored365 = (int(copy365) & 1023) + 1 // #365
fn value_365() int { return (int(isize(i64_b)) & 1023) + 1 } // #365
fn from_copy_365() int { return (int(copy365) & 1023) + 1 } // #365
const copy366 = isize(u64_a) // #366
const size366 = (int(isize(u64_a)) & 1023) + 1 // #366
const stored366 = (int(copy366) & 1023) + 1 // #366
fn value_366() int { return (int(isize(u64_a)) & 1023) + 1 } // #366
fn from_copy_366() int { return (int(copy366) & 1023) + 1 } // #366
const copy367 = isize(u64_b) // #367
const size367 = (int(isize(u64_b)) & 1023) + 1 // #367
const stored367 = (int(copy367) & 1023) + 1 // #367
fn value_367() int { return (int(isize(u64_b)) & 1023) + 1 } // #367
fn from_copy_367() int { return (int(copy367) & 1023) + 1 } // #367
const copy368 = isize(int_a) // #368
const size368 = (int(isize(int_a)) & 1023) + 1 // #368
const stored368 = (int(copy368) & 1023) + 1 // #368
fn value_368() int { return (int(isize(int_a)) & 1023) + 1 } // #368
fn from_copy_368() int { return (int(copy368) & 1023) + 1 } // #368
const copy369 = isize(int_b) // #369
const size369 = (int(isize(int_b)) & 1023) + 1 // #369
const stored369 = (int(copy369) & 1023) + 1 // #369
fn value_369() int { return (int(isize(int_b)) & 1023) + 1 } // #369
fn from_copy_369() int { return (int(copy369) & 1023) + 1 } // #369
const copy370 = isize(lit_a) // #370
const size370 = (int(isize(lit_a)) & 1023) + 1 // #370
const stored370 = (int(copy370) & 1023) + 1 // #370
fn value_370() int { return (int(isize(lit_a)) & 1023) + 1 } // #370
fn from_copy_370() int { return (int(copy370) & 1023) + 1 } // #370
const copy371 = isize(lit_b) // #371
const size371 = (int(isize(lit_b)) & 1023) + 1 // #371
const stored371 = (int(copy371) & 1023) + 1 // #371
fn value_371() int { return (int(isize(lit_b)) & 1023) + 1 } // #371
fn from_copy_371() int { return (int(copy371) & 1023) + 1 } // #371
const copy372 = isize(sum_a) // #372
const size372 = (int(isize(sum_a)) & 1023) + 1 // #372
const stored372 = (int(copy372) & 1023) + 1 // #372
fn value_372() int { return (int(isize(sum_a)) & 1023) + 1 } // #372
fn from_copy_372() int { return (int(copy372) & 1023) + 1 } // #372
const copy373 = isize(sum_b) // #373
const size373 = (int(isize(sum_b)) & 1023) + 1 // #373
const stored373 = (int(copy373) & 1023) + 1 // #373
fn value_373() int { return (int(isize(sum_b)) & 1023) + 1 } // #373
fn from_copy_373() int { return (int(copy373) & 1023) + 1 } // #373
const copy374 = isize(rune_a) // #374
const size374 = (int(isize(rune_a)) & 1023) + 1 // #374
const stored374 = (int(copy374) & 1023) + 1 // #374
fn value_374() int { return (int(isize(rune_a)) & 1023) + 1 } // #374
fn from_copy_374() int { return (int(copy374) & 1023) + 1 } // #374
const copy375 = isize(rune_b) // #375
const size375 = (int(isize(rune_b)) & 1023) + 1 // #375
const stored375 = (int(copy375) & 1023) + 1 // #375
fn value_375() int { return (int(isize(rune_b)) & 1023) + 1 } // #375
fn from_copy_375() int { return (int(copy375) & 1023) + 1 } // #375
const copy376 = isize(usize_a) // #376
const size376 = (int(isize(usize_a)) & 1023) + 1 // #376
const stored376 = (int(copy376) & 1023) + 1 // #376
fn value_376() int { return (int(isize(usize_a)) & 1023) + 1 } // #376
fn from_copy_376() int { return (int(copy376) & 1023) + 1 } // #376
const copy377 = isize(usize_b) // #377
const size377 = (int(isize(usize_b)) & 1023) + 1 // #377
const stored377 = (int(copy377) & 1023) + 1 // #377
fn value_377() int { return (int(isize(usize_b)) & 1023) + 1 } // #377
fn from_copy_377() int { return (int(copy377) & 1023) + 1 } // #377
const copy378 = isize(isize_a) // #378
const size378 = (int(isize(isize_a)) & 1023) + 1 // #378
const stored378 = (int(copy378) & 1023) + 1 // #378
fn value_378() int { return (int(isize(isize_a)) & 1023) + 1 } // #378
fn from_copy_378() int { return (int(copy378) & 1023) + 1 } // #378
const copy379 = isize(isize_b) // #379
const size379 = (int(isize(isize_b)) & 1023) + 1 // #379
const stored379 = (int(copy379) & 1023) + 1 // #379
fn value_379() int { return (int(isize(isize_b)) & 1023) + 1 } // #379
fn from_copy_379() int { return (int(copy379) & 1023) + 1 } // #379
const copy380 = isize(char_a) // #380
const size380 = (int(isize(char_a)) & 1023) + 1 // #380
const stored380 = (int(copy380) & 1023) + 1 // #380
fn value_380() int { return (int(isize(char_a)) & 1023) + 1 } // #380
fn from_copy_380() int { return (int(copy380) & 1023) + 1 } // #380
const copy381 = isize(char_b) // #381
const size381 = (int(isize(char_b)) & 1023) + 1 // #381
const stored381 = (int(copy381) & 1023) + 1 // #381
fn value_381() int { return (int(isize(char_b)) & 1023) + 1 } // #381
fn from_copy_381() int { return (int(copy381) & 1023) + 1 } // #381
const copy382 = isize(size_a) // #382
const size382 = (int(isize(size_a)) & 1023) + 1 // #382
const stored382 = (int(copy382) & 1023) + 1 // #382
fn value_382() int { return (int(isize(size_a)) & 1023) + 1 } // #382
fn from_copy_382() int { return (int(copy382) & 1023) + 1 } // #382
const copy383 = isize(size_b) // #383
const size383 = (int(isize(size_b)) & 1023) + 1 // #383
const stored383 = (int(copy383) & 1023) + 1 // #383
fn value_383() int { return (int(isize(size_b)) & 1023) + 1 } // #383
fn from_copy_383() int { return (int(copy383) & 1023) + 1 } // #383

fn part0(mut c Counter) {
	c.check('i8(i8_a)', size0, [size0]u8{}.len, [(int(i8(i8_a)) & 1023) + 1]u8{}.len, stored0, [stored0]u8{}.len) // #0
	c.compare('i8(i8_a)', size0, value_0()) // #0
	c.compare('stored i8(i8_a)', stored0, from_copy_0()) // #0
	c.check('i8(i8_b)', size1, [size1]u8{}.len, [(int(i8(i8_b)) & 1023) + 1]u8{}.len, stored1, [stored1]u8{}.len) // #1
	c.compare('i8(i8_b)', size1, value_1()) // #1
	c.compare('stored i8(i8_b)', stored1, from_copy_1()) // #1
	c.check('i8(u8_a)', size2, [size2]u8{}.len, [(int(i8(u8_a)) & 1023) + 1]u8{}.len, stored2, [stored2]u8{}.len) // #2
	c.compare('i8(u8_a)', size2, value_2()) // #2
	c.compare('stored i8(u8_a)', stored2, from_copy_2()) // #2
	c.check('i8(u8_b)', size3, [size3]u8{}.len, [(int(i8(u8_b)) & 1023) + 1]u8{}.len, stored3, [stored3]u8{}.len) // #3
	c.compare('i8(u8_b)', size3, value_3()) // #3
	c.compare('stored i8(u8_b)', stored3, from_copy_3()) // #3
	c.check('i8(i16_a)', size4, [size4]u8{}.len, [(int(i8(i16_a)) & 1023) + 1]u8{}.len, stored4, [stored4]u8{}.len) // #4
	c.compare('i8(i16_a)', size4, value_4()) // #4
	c.compare('stored i8(i16_a)', stored4, from_copy_4()) // #4
	c.check('i8(i16_b)', size5, [size5]u8{}.len, [(int(i8(i16_b)) & 1023) + 1]u8{}.len, stored5, [stored5]u8{}.len) // #5
	c.compare('i8(i16_b)', size5, value_5()) // #5
	c.compare('stored i8(i16_b)', stored5, from_copy_5()) // #5
	c.check('i8(u16_a)', size6, [size6]u8{}.len, [(int(i8(u16_a)) & 1023) + 1]u8{}.len, stored6, [stored6]u8{}.len) // #6
	c.compare('i8(u16_a)', size6, value_6()) // #6
	c.compare('stored i8(u16_a)', stored6, from_copy_6()) // #6
	c.check('i8(u16_b)', size7, [size7]u8{}.len, [(int(i8(u16_b)) & 1023) + 1]u8{}.len, stored7, [stored7]u8{}.len) // #7
	c.compare('i8(u16_b)', size7, value_7()) // #7
	c.compare('stored i8(u16_b)', stored7, from_copy_7()) // #7
	c.check('i8(i32_a)', size8, [size8]u8{}.len, [(int(i8(i32_a)) & 1023) + 1]u8{}.len, stored8, [stored8]u8{}.len) // #8
	c.compare('i8(i32_a)', size8, value_8()) // #8
	c.compare('stored i8(i32_a)', stored8, from_copy_8()) // #8
	c.check('i8(i32_b)', size9, [size9]u8{}.len, [(int(i8(i32_b)) & 1023) + 1]u8{}.len, stored9, [stored9]u8{}.len) // #9
	c.compare('i8(i32_b)', size9, value_9()) // #9
	c.compare('stored i8(i32_b)', stored9, from_copy_9()) // #9
	c.check('i8(u32_a)', size10, [size10]u8{}.len, [(int(i8(u32_a)) & 1023) + 1]u8{}.len, stored10, [stored10]u8{}.len) // #10
	c.compare('i8(u32_a)', size10, value_10()) // #10
	c.compare('stored i8(u32_a)', stored10, from_copy_10()) // #10
	c.check('i8(u32_b)', size11, [size11]u8{}.len, [(int(i8(u32_b)) & 1023) + 1]u8{}.len, stored11, [stored11]u8{}.len) // #11
	c.compare('i8(u32_b)', size11, value_11()) // #11
	c.compare('stored i8(u32_b)', stored11, from_copy_11()) // #11
	c.check('i8(i64_a)', size12, [size12]u8{}.len, [(int(i8(i64_a)) & 1023) + 1]u8{}.len, stored12, [stored12]u8{}.len) // #12
	c.compare('i8(i64_a)', size12, value_12()) // #12
	c.compare('stored i8(i64_a)', stored12, from_copy_12()) // #12
	c.check('i8(i64_b)', size13, [size13]u8{}.len, [(int(i8(i64_b)) & 1023) + 1]u8{}.len, stored13, [stored13]u8{}.len) // #13
	c.compare('i8(i64_b)', size13, value_13()) // #13
	c.compare('stored i8(i64_b)', stored13, from_copy_13()) // #13
	c.check('i8(u64_a)', size14, [size14]u8{}.len, [(int(i8(u64_a)) & 1023) + 1]u8{}.len, stored14, [stored14]u8{}.len) // #14
	c.compare('i8(u64_a)', size14, value_14()) // #14
	c.compare('stored i8(u64_a)', stored14, from_copy_14()) // #14
	c.check('i8(u64_b)', size15, [size15]u8{}.len, [(int(i8(u64_b)) & 1023) + 1]u8{}.len, stored15, [stored15]u8{}.len) // #15
	c.compare('i8(u64_b)', size15, value_15()) // #15
	c.compare('stored i8(u64_b)', stored15, from_copy_15()) // #15
	c.check('i8(int_a)', size16, [size16]u8{}.len, [(int(i8(int_a)) & 1023) + 1]u8{}.len, stored16, [stored16]u8{}.len) // #16
	c.compare('i8(int_a)', size16, value_16()) // #16
	c.compare('stored i8(int_a)', stored16, from_copy_16()) // #16
	c.check('i8(int_b)', size17, [size17]u8{}.len, [(int(i8(int_b)) & 1023) + 1]u8{}.len, stored17, [stored17]u8{}.len) // #17
	c.compare('i8(int_b)', size17, value_17()) // #17
	c.compare('stored i8(int_b)', stored17, from_copy_17()) // #17
	c.check('i8(lit_a)', size18, [size18]u8{}.len, [(int(i8(lit_a)) & 1023) + 1]u8{}.len, stored18, [stored18]u8{}.len) // #18
	c.compare('i8(lit_a)', size18, value_18()) // #18
	c.compare('stored i8(lit_a)', stored18, from_copy_18()) // #18
	c.check('i8(lit_b)', size19, [size19]u8{}.len, [(int(i8(lit_b)) & 1023) + 1]u8{}.len, stored19, [stored19]u8{}.len) // #19
	c.compare('i8(lit_b)', size19, value_19()) // #19
	c.compare('stored i8(lit_b)', stored19, from_copy_19()) // #19
	c.check('i8(sum_a)', size20, [size20]u8{}.len, [(int(i8(sum_a)) & 1023) + 1]u8{}.len, stored20, [stored20]u8{}.len) // #20
	c.compare('i8(sum_a)', size20, value_20()) // #20
	c.compare('stored i8(sum_a)', stored20, from_copy_20()) // #20
	c.check('i8(sum_b)', size21, [size21]u8{}.len, [(int(i8(sum_b)) & 1023) + 1]u8{}.len, stored21, [stored21]u8{}.len) // #21
	c.compare('i8(sum_b)', size21, value_21()) // #21
	c.compare('stored i8(sum_b)', stored21, from_copy_21()) // #21
	c.check('i8(rune_a)', size22, [size22]u8{}.len, [(int(i8(rune_a)) & 1023) + 1]u8{}.len, stored22, [stored22]u8{}.len) // #22
	c.compare('i8(rune_a)', size22, value_22()) // #22
	c.compare('stored i8(rune_a)', stored22, from_copy_22()) // #22
	c.check('i8(rune_b)', size23, [size23]u8{}.len, [(int(i8(rune_b)) & 1023) + 1]u8{}.len, stored23, [stored23]u8{}.len) // #23
	c.compare('i8(rune_b)', size23, value_23()) // #23
	c.compare('stored i8(rune_b)', stored23, from_copy_23()) // #23
	c.check('i8(usize_a)', size24, [size24]u8{}.len, [(int(i8(usize_a)) & 1023) + 1]u8{}.len, stored24, [stored24]u8{}.len) // #24
	c.compare('i8(usize_a)', size24, value_24()) // #24
	c.compare('stored i8(usize_a)', stored24, from_copy_24()) // #24
	c.check('i8(usize_b)', size25, [size25]u8{}.len, [(int(i8(usize_b)) & 1023) + 1]u8{}.len, stored25, [stored25]u8{}.len) // #25
	c.compare('i8(usize_b)', size25, value_25()) // #25
	c.compare('stored i8(usize_b)', stored25, from_copy_25()) // #25
	c.check('i8(isize_a)', size26, [size26]u8{}.len, [(int(i8(isize_a)) & 1023) + 1]u8{}.len, stored26, [stored26]u8{}.len) // #26
	c.compare('i8(isize_a)', size26, value_26()) // #26
	c.compare('stored i8(isize_a)', stored26, from_copy_26()) // #26
	c.check('i8(isize_b)', size27, [size27]u8{}.len, [(int(i8(isize_b)) & 1023) + 1]u8{}.len, stored27, [stored27]u8{}.len) // #27
	c.compare('i8(isize_b)', size27, value_27()) // #27
	c.compare('stored i8(isize_b)', stored27, from_copy_27()) // #27
	c.check('i8(char_a)', size28, [size28]u8{}.len, [(int(i8(char_a)) & 1023) + 1]u8{}.len, stored28, [stored28]u8{}.len) // #28
	c.compare('i8(char_a)', size28, value_28()) // #28
	c.compare('stored i8(char_a)', stored28, from_copy_28()) // #28
	c.check('i8(char_b)', size29, [size29]u8{}.len, [(int(i8(char_b)) & 1023) + 1]u8{}.len, stored29, [stored29]u8{}.len) // #29
	c.compare('i8(char_b)', size29, value_29()) // #29
	c.compare('stored i8(char_b)', stored29, from_copy_29()) // #29
}

fn part1(mut c Counter) {
	c.check('i8(size_a)', size30, [size30]u8{}.len, [(int(i8(size_a)) & 1023) + 1]u8{}.len, stored30, [stored30]u8{}.len) // #30
	c.compare('i8(size_a)', size30, value_30()) // #30
	c.compare('stored i8(size_a)', stored30, from_copy_30()) // #30
	c.check('i8(size_b)', size31, [size31]u8{}.len, [(int(i8(size_b)) & 1023) + 1]u8{}.len, stored31, [stored31]u8{}.len) // #31
	c.compare('i8(size_b)', size31, value_31()) // #31
	c.compare('stored i8(size_b)', stored31, from_copy_31()) // #31
	c.check('u8(i8_a)', size32, [size32]u8{}.len, [(int(u8(i8_a)) & 1023) + 1]u8{}.len, stored32, [stored32]u8{}.len) // #32
	c.compare('u8(i8_a)', size32, value_32()) // #32
	c.compare('stored u8(i8_a)', stored32, from_copy_32()) // #32
	c.check('u8(i8_b)', size33, [size33]u8{}.len, [(int(u8(i8_b)) & 1023) + 1]u8{}.len, stored33, [stored33]u8{}.len) // #33
	c.compare('u8(i8_b)', size33, value_33()) // #33
	c.compare('stored u8(i8_b)', stored33, from_copy_33()) // #33
	c.check('u8(u8_a)', size34, [size34]u8{}.len, [(int(u8(u8_a)) & 1023) + 1]u8{}.len, stored34, [stored34]u8{}.len) // #34
	c.compare('u8(u8_a)', size34, value_34()) // #34
	c.compare('stored u8(u8_a)', stored34, from_copy_34()) // #34
	c.check('u8(u8_b)', size35, [size35]u8{}.len, [(int(u8(u8_b)) & 1023) + 1]u8{}.len, stored35, [stored35]u8{}.len) // #35
	c.compare('u8(u8_b)', size35, value_35()) // #35
	c.compare('stored u8(u8_b)', stored35, from_copy_35()) // #35
	c.check('u8(i16_a)', size36, [size36]u8{}.len, [(int(u8(i16_a)) & 1023) + 1]u8{}.len, stored36, [stored36]u8{}.len) // #36
	c.compare('u8(i16_a)', size36, value_36()) // #36
	c.compare('stored u8(i16_a)', stored36, from_copy_36()) // #36
	c.check('u8(i16_b)', size37, [size37]u8{}.len, [(int(u8(i16_b)) & 1023) + 1]u8{}.len, stored37, [stored37]u8{}.len) // #37
	c.compare('u8(i16_b)', size37, value_37()) // #37
	c.compare('stored u8(i16_b)', stored37, from_copy_37()) // #37
	c.check('u8(u16_a)', size38, [size38]u8{}.len, [(int(u8(u16_a)) & 1023) + 1]u8{}.len, stored38, [stored38]u8{}.len) // #38
	c.compare('u8(u16_a)', size38, value_38()) // #38
	c.compare('stored u8(u16_a)', stored38, from_copy_38()) // #38
	c.check('u8(u16_b)', size39, [size39]u8{}.len, [(int(u8(u16_b)) & 1023) + 1]u8{}.len, stored39, [stored39]u8{}.len) // #39
	c.compare('u8(u16_b)', size39, value_39()) // #39
	c.compare('stored u8(u16_b)', stored39, from_copy_39()) // #39
	c.check('u8(i32_a)', size40, [size40]u8{}.len, [(int(u8(i32_a)) & 1023) + 1]u8{}.len, stored40, [stored40]u8{}.len) // #40
	c.compare('u8(i32_a)', size40, value_40()) // #40
	c.compare('stored u8(i32_a)', stored40, from_copy_40()) // #40
	c.check('u8(i32_b)', size41, [size41]u8{}.len, [(int(u8(i32_b)) & 1023) + 1]u8{}.len, stored41, [stored41]u8{}.len) // #41
	c.compare('u8(i32_b)', size41, value_41()) // #41
	c.compare('stored u8(i32_b)', stored41, from_copy_41()) // #41
	c.check('u8(u32_a)', size42, [size42]u8{}.len, [(int(u8(u32_a)) & 1023) + 1]u8{}.len, stored42, [stored42]u8{}.len) // #42
	c.compare('u8(u32_a)', size42, value_42()) // #42
	c.compare('stored u8(u32_a)', stored42, from_copy_42()) // #42
	c.check('u8(u32_b)', size43, [size43]u8{}.len, [(int(u8(u32_b)) & 1023) + 1]u8{}.len, stored43, [stored43]u8{}.len) // #43
	c.compare('u8(u32_b)', size43, value_43()) // #43
	c.compare('stored u8(u32_b)', stored43, from_copy_43()) // #43
	c.check('u8(i64_a)', size44, [size44]u8{}.len, [(int(u8(i64_a)) & 1023) + 1]u8{}.len, stored44, [stored44]u8{}.len) // #44
	c.compare('u8(i64_a)', size44, value_44()) // #44
	c.compare('stored u8(i64_a)', stored44, from_copy_44()) // #44
	c.check('u8(i64_b)', size45, [size45]u8{}.len, [(int(u8(i64_b)) & 1023) + 1]u8{}.len, stored45, [stored45]u8{}.len) // #45
	c.compare('u8(i64_b)', size45, value_45()) // #45
	c.compare('stored u8(i64_b)', stored45, from_copy_45()) // #45
	c.check('u8(u64_a)', size46, [size46]u8{}.len, [(int(u8(u64_a)) & 1023) + 1]u8{}.len, stored46, [stored46]u8{}.len) // #46
	c.compare('u8(u64_a)', size46, value_46()) // #46
	c.compare('stored u8(u64_a)', stored46, from_copy_46()) // #46
	c.check('u8(u64_b)', size47, [size47]u8{}.len, [(int(u8(u64_b)) & 1023) + 1]u8{}.len, stored47, [stored47]u8{}.len) // #47
	c.compare('u8(u64_b)', size47, value_47()) // #47
	c.compare('stored u8(u64_b)', stored47, from_copy_47()) // #47
	c.check('u8(int_a)', size48, [size48]u8{}.len, [(int(u8(int_a)) & 1023) + 1]u8{}.len, stored48, [stored48]u8{}.len) // #48
	c.compare('u8(int_a)', size48, value_48()) // #48
	c.compare('stored u8(int_a)', stored48, from_copy_48()) // #48
	c.check('u8(int_b)', size49, [size49]u8{}.len, [(int(u8(int_b)) & 1023) + 1]u8{}.len, stored49, [stored49]u8{}.len) // #49
	c.compare('u8(int_b)', size49, value_49()) // #49
	c.compare('stored u8(int_b)', stored49, from_copy_49()) // #49
	c.check('u8(lit_a)', size50, [size50]u8{}.len, [(int(u8(lit_a)) & 1023) + 1]u8{}.len, stored50, [stored50]u8{}.len) // #50
	c.compare('u8(lit_a)', size50, value_50()) // #50
	c.compare('stored u8(lit_a)', stored50, from_copy_50()) // #50
	c.check('u8(lit_b)', size51, [size51]u8{}.len, [(int(u8(lit_b)) & 1023) + 1]u8{}.len, stored51, [stored51]u8{}.len) // #51
	c.compare('u8(lit_b)', size51, value_51()) // #51
	c.compare('stored u8(lit_b)', stored51, from_copy_51()) // #51
	c.check('u8(sum_a)', size52, [size52]u8{}.len, [(int(u8(sum_a)) & 1023) + 1]u8{}.len, stored52, [stored52]u8{}.len) // #52
	c.compare('u8(sum_a)', size52, value_52()) // #52
	c.compare('stored u8(sum_a)', stored52, from_copy_52()) // #52
	c.check('u8(sum_b)', size53, [size53]u8{}.len, [(int(u8(sum_b)) & 1023) + 1]u8{}.len, stored53, [stored53]u8{}.len) // #53
	c.compare('u8(sum_b)', size53, value_53()) // #53
	c.compare('stored u8(sum_b)', stored53, from_copy_53()) // #53
	c.check('u8(rune_a)', size54, [size54]u8{}.len, [(int(u8(rune_a)) & 1023) + 1]u8{}.len, stored54, [stored54]u8{}.len) // #54
	c.compare('u8(rune_a)', size54, value_54()) // #54
	c.compare('stored u8(rune_a)', stored54, from_copy_54()) // #54
	c.check('u8(rune_b)', size55, [size55]u8{}.len, [(int(u8(rune_b)) & 1023) + 1]u8{}.len, stored55, [stored55]u8{}.len) // #55
	c.compare('u8(rune_b)', size55, value_55()) // #55
	c.compare('stored u8(rune_b)', stored55, from_copy_55()) // #55
	c.check('u8(usize_a)', size56, [size56]u8{}.len, [(int(u8(usize_a)) & 1023) + 1]u8{}.len, stored56, [stored56]u8{}.len) // #56
	c.compare('u8(usize_a)', size56, value_56()) // #56
	c.compare('stored u8(usize_a)', stored56, from_copy_56()) // #56
	c.check('u8(usize_b)', size57, [size57]u8{}.len, [(int(u8(usize_b)) & 1023) + 1]u8{}.len, stored57, [stored57]u8{}.len) // #57
	c.compare('u8(usize_b)', size57, value_57()) // #57
	c.compare('stored u8(usize_b)', stored57, from_copy_57()) // #57
	c.check('u8(isize_a)', size58, [size58]u8{}.len, [(int(u8(isize_a)) & 1023) + 1]u8{}.len, stored58, [stored58]u8{}.len) // #58
	c.compare('u8(isize_a)', size58, value_58()) // #58
	c.compare('stored u8(isize_a)', stored58, from_copy_58()) // #58
	c.check('u8(isize_b)', size59, [size59]u8{}.len, [(int(u8(isize_b)) & 1023) + 1]u8{}.len, stored59, [stored59]u8{}.len) // #59
	c.compare('u8(isize_b)', size59, value_59()) // #59
	c.compare('stored u8(isize_b)', stored59, from_copy_59()) // #59
}

fn part2(mut c Counter) {
	c.check('u8(char_a)', size60, [size60]u8{}.len, [(int(u8(char_a)) & 1023) + 1]u8{}.len, stored60, [stored60]u8{}.len) // #60
	c.compare('u8(char_a)', size60, value_60()) // #60
	c.compare('stored u8(char_a)', stored60, from_copy_60()) // #60
	c.check('u8(char_b)', size61, [size61]u8{}.len, [(int(u8(char_b)) & 1023) + 1]u8{}.len, stored61, [stored61]u8{}.len) // #61
	c.compare('u8(char_b)', size61, value_61()) // #61
	c.compare('stored u8(char_b)', stored61, from_copy_61()) // #61
	c.check('u8(size_a)', size62, [size62]u8{}.len, [(int(u8(size_a)) & 1023) + 1]u8{}.len, stored62, [stored62]u8{}.len) // #62
	c.compare('u8(size_a)', size62, value_62()) // #62
	c.compare('stored u8(size_a)', stored62, from_copy_62()) // #62
	c.check('u8(size_b)', size63, [size63]u8{}.len, [(int(u8(size_b)) & 1023) + 1]u8{}.len, stored63, [stored63]u8{}.len) // #63
	c.compare('u8(size_b)', size63, value_63()) // #63
	c.compare('stored u8(size_b)', stored63, from_copy_63()) // #63
	c.check('i16(i8_a)', size64, [size64]u8{}.len, [(int(i16(i8_a)) & 1023) + 1]u8{}.len, stored64, [stored64]u8{}.len) // #64
	c.compare('i16(i8_a)', size64, value_64()) // #64
	c.compare('stored i16(i8_a)', stored64, from_copy_64()) // #64
	c.check('i16(i8_b)', size65, [size65]u8{}.len, [(int(i16(i8_b)) & 1023) + 1]u8{}.len, stored65, [stored65]u8{}.len) // #65
	c.compare('i16(i8_b)', size65, value_65()) // #65
	c.compare('stored i16(i8_b)', stored65, from_copy_65()) // #65
	c.check('i16(u8_a)', size66, [size66]u8{}.len, [(int(i16(u8_a)) & 1023) + 1]u8{}.len, stored66, [stored66]u8{}.len) // #66
	c.compare('i16(u8_a)', size66, value_66()) // #66
	c.compare('stored i16(u8_a)', stored66, from_copy_66()) // #66
	c.check('i16(u8_b)', size67, [size67]u8{}.len, [(int(i16(u8_b)) & 1023) + 1]u8{}.len, stored67, [stored67]u8{}.len) // #67
	c.compare('i16(u8_b)', size67, value_67()) // #67
	c.compare('stored i16(u8_b)', stored67, from_copy_67()) // #67
	c.check('i16(i16_a)', size68, [size68]u8{}.len, [(int(i16(i16_a)) & 1023) + 1]u8{}.len, stored68, [stored68]u8{}.len) // #68
	c.compare('i16(i16_a)', size68, value_68()) // #68
	c.compare('stored i16(i16_a)', stored68, from_copy_68()) // #68
	c.check('i16(i16_b)', size69, [size69]u8{}.len, [(int(i16(i16_b)) & 1023) + 1]u8{}.len, stored69, [stored69]u8{}.len) // #69
	c.compare('i16(i16_b)', size69, value_69()) // #69
	c.compare('stored i16(i16_b)', stored69, from_copy_69()) // #69
	c.check('i16(u16_a)', size70, [size70]u8{}.len, [(int(i16(u16_a)) & 1023) + 1]u8{}.len, stored70, [stored70]u8{}.len) // #70
	c.compare('i16(u16_a)', size70, value_70()) // #70
	c.compare('stored i16(u16_a)', stored70, from_copy_70()) // #70
	c.check('i16(u16_b)', size71, [size71]u8{}.len, [(int(i16(u16_b)) & 1023) + 1]u8{}.len, stored71, [stored71]u8{}.len) // #71
	c.compare('i16(u16_b)', size71, value_71()) // #71
	c.compare('stored i16(u16_b)', stored71, from_copy_71()) // #71
	c.check('i16(i32_a)', size72, [size72]u8{}.len, [(int(i16(i32_a)) & 1023) + 1]u8{}.len, stored72, [stored72]u8{}.len) // #72
	c.compare('i16(i32_a)', size72, value_72()) // #72
	c.compare('stored i16(i32_a)', stored72, from_copy_72()) // #72
	c.check('i16(i32_b)', size73, [size73]u8{}.len, [(int(i16(i32_b)) & 1023) + 1]u8{}.len, stored73, [stored73]u8{}.len) // #73
	c.compare('i16(i32_b)', size73, value_73()) // #73
	c.compare('stored i16(i32_b)', stored73, from_copy_73()) // #73
	c.check('i16(u32_a)', size74, [size74]u8{}.len, [(int(i16(u32_a)) & 1023) + 1]u8{}.len, stored74, [stored74]u8{}.len) // #74
	c.compare('i16(u32_a)', size74, value_74()) // #74
	c.compare('stored i16(u32_a)', stored74, from_copy_74()) // #74
	c.check('i16(u32_b)', size75, [size75]u8{}.len, [(int(i16(u32_b)) & 1023) + 1]u8{}.len, stored75, [stored75]u8{}.len) // #75
	c.compare('i16(u32_b)', size75, value_75()) // #75
	c.compare('stored i16(u32_b)', stored75, from_copy_75()) // #75
	c.check('i16(i64_a)', size76, [size76]u8{}.len, [(int(i16(i64_a)) & 1023) + 1]u8{}.len, stored76, [stored76]u8{}.len) // #76
	c.compare('i16(i64_a)', size76, value_76()) // #76
	c.compare('stored i16(i64_a)', stored76, from_copy_76()) // #76
	c.check('i16(i64_b)', size77, [size77]u8{}.len, [(int(i16(i64_b)) & 1023) + 1]u8{}.len, stored77, [stored77]u8{}.len) // #77
	c.compare('i16(i64_b)', size77, value_77()) // #77
	c.compare('stored i16(i64_b)', stored77, from_copy_77()) // #77
	c.check('i16(u64_a)', size78, [size78]u8{}.len, [(int(i16(u64_a)) & 1023) + 1]u8{}.len, stored78, [stored78]u8{}.len) // #78
	c.compare('i16(u64_a)', size78, value_78()) // #78
	c.compare('stored i16(u64_a)', stored78, from_copy_78()) // #78
	c.check('i16(u64_b)', size79, [size79]u8{}.len, [(int(i16(u64_b)) & 1023) + 1]u8{}.len, stored79, [stored79]u8{}.len) // #79
	c.compare('i16(u64_b)', size79, value_79()) // #79
	c.compare('stored i16(u64_b)', stored79, from_copy_79()) // #79
	c.check('i16(int_a)', size80, [size80]u8{}.len, [(int(i16(int_a)) & 1023) + 1]u8{}.len, stored80, [stored80]u8{}.len) // #80
	c.compare('i16(int_a)', size80, value_80()) // #80
	c.compare('stored i16(int_a)', stored80, from_copy_80()) // #80
	c.check('i16(int_b)', size81, [size81]u8{}.len, [(int(i16(int_b)) & 1023) + 1]u8{}.len, stored81, [stored81]u8{}.len) // #81
	c.compare('i16(int_b)', size81, value_81()) // #81
	c.compare('stored i16(int_b)', stored81, from_copy_81()) // #81
	c.check('i16(lit_a)', size82, [size82]u8{}.len, [(int(i16(lit_a)) & 1023) + 1]u8{}.len, stored82, [stored82]u8{}.len) // #82
	c.compare('i16(lit_a)', size82, value_82()) // #82
	c.compare('stored i16(lit_a)', stored82, from_copy_82()) // #82
	c.check('i16(lit_b)', size83, [size83]u8{}.len, [(int(i16(lit_b)) & 1023) + 1]u8{}.len, stored83, [stored83]u8{}.len) // #83
	c.compare('i16(lit_b)', size83, value_83()) // #83
	c.compare('stored i16(lit_b)', stored83, from_copy_83()) // #83
	c.check('i16(sum_a)', size84, [size84]u8{}.len, [(int(i16(sum_a)) & 1023) + 1]u8{}.len, stored84, [stored84]u8{}.len) // #84
	c.compare('i16(sum_a)', size84, value_84()) // #84
	c.compare('stored i16(sum_a)', stored84, from_copy_84()) // #84
	c.check('i16(sum_b)', size85, [size85]u8{}.len, [(int(i16(sum_b)) & 1023) + 1]u8{}.len, stored85, [stored85]u8{}.len) // #85
	c.compare('i16(sum_b)', size85, value_85()) // #85
	c.compare('stored i16(sum_b)', stored85, from_copy_85()) // #85
	c.check('i16(rune_a)', size86, [size86]u8{}.len, [(int(i16(rune_a)) & 1023) + 1]u8{}.len, stored86, [stored86]u8{}.len) // #86
	c.compare('i16(rune_a)', size86, value_86()) // #86
	c.compare('stored i16(rune_a)', stored86, from_copy_86()) // #86
	c.check('i16(rune_b)', size87, [size87]u8{}.len, [(int(i16(rune_b)) & 1023) + 1]u8{}.len, stored87, [stored87]u8{}.len) // #87
	c.compare('i16(rune_b)', size87, value_87()) // #87
	c.compare('stored i16(rune_b)', stored87, from_copy_87()) // #87
	c.check('i16(usize_a)', size88, [size88]u8{}.len, [(int(i16(usize_a)) & 1023) + 1]u8{}.len, stored88, [stored88]u8{}.len) // #88
	c.compare('i16(usize_a)', size88, value_88()) // #88
	c.compare('stored i16(usize_a)', stored88, from_copy_88()) // #88
	c.check('i16(usize_b)', size89, [size89]u8{}.len, [(int(i16(usize_b)) & 1023) + 1]u8{}.len, stored89, [stored89]u8{}.len) // #89
	c.compare('i16(usize_b)', size89, value_89()) // #89
	c.compare('stored i16(usize_b)', stored89, from_copy_89()) // #89
}

fn part3(mut c Counter) {
	c.check('i16(isize_a)', size90, [size90]u8{}.len, [(int(i16(isize_a)) & 1023) + 1]u8{}.len, stored90, [stored90]u8{}.len) // #90
	c.compare('i16(isize_a)', size90, value_90()) // #90
	c.compare('stored i16(isize_a)', stored90, from_copy_90()) // #90
	c.check('i16(isize_b)', size91, [size91]u8{}.len, [(int(i16(isize_b)) & 1023) + 1]u8{}.len, stored91, [stored91]u8{}.len) // #91
	c.compare('i16(isize_b)', size91, value_91()) // #91
	c.compare('stored i16(isize_b)', stored91, from_copy_91()) // #91
	c.check('i16(char_a)', size92, [size92]u8{}.len, [(int(i16(char_a)) & 1023) + 1]u8{}.len, stored92, [stored92]u8{}.len) // #92
	c.compare('i16(char_a)', size92, value_92()) // #92
	c.compare('stored i16(char_a)', stored92, from_copy_92()) // #92
	c.check('i16(char_b)', size93, [size93]u8{}.len, [(int(i16(char_b)) & 1023) + 1]u8{}.len, stored93, [stored93]u8{}.len) // #93
	c.compare('i16(char_b)', size93, value_93()) // #93
	c.compare('stored i16(char_b)', stored93, from_copy_93()) // #93
	c.check('i16(size_a)', size94, [size94]u8{}.len, [(int(i16(size_a)) & 1023) + 1]u8{}.len, stored94, [stored94]u8{}.len) // #94
	c.compare('i16(size_a)', size94, value_94()) // #94
	c.compare('stored i16(size_a)', stored94, from_copy_94()) // #94
	c.check('i16(size_b)', size95, [size95]u8{}.len, [(int(i16(size_b)) & 1023) + 1]u8{}.len, stored95, [stored95]u8{}.len) // #95
	c.compare('i16(size_b)', size95, value_95()) // #95
	c.compare('stored i16(size_b)', stored95, from_copy_95()) // #95
	c.check('u16(i8_a)', size96, [size96]u8{}.len, [(int(u16(i8_a)) & 1023) + 1]u8{}.len, stored96, [stored96]u8{}.len) // #96
	c.compare('u16(i8_a)', size96, value_96()) // #96
	c.compare('stored u16(i8_a)', stored96, from_copy_96()) // #96
	c.check('u16(i8_b)', size97, [size97]u8{}.len, [(int(u16(i8_b)) & 1023) + 1]u8{}.len, stored97, [stored97]u8{}.len) // #97
	c.compare('u16(i8_b)', size97, value_97()) // #97
	c.compare('stored u16(i8_b)', stored97, from_copy_97()) // #97
	c.check('u16(u8_a)', size98, [size98]u8{}.len, [(int(u16(u8_a)) & 1023) + 1]u8{}.len, stored98, [stored98]u8{}.len) // #98
	c.compare('u16(u8_a)', size98, value_98()) // #98
	c.compare('stored u16(u8_a)', stored98, from_copy_98()) // #98
	c.check('u16(u8_b)', size99, [size99]u8{}.len, [(int(u16(u8_b)) & 1023) + 1]u8{}.len, stored99, [stored99]u8{}.len) // #99
	c.compare('u16(u8_b)', size99, value_99()) // #99
	c.compare('stored u16(u8_b)', stored99, from_copy_99()) // #99
	c.check('u16(i16_a)', size100, [size100]u8{}.len, [(int(u16(i16_a)) & 1023) + 1]u8{}.len, stored100, [stored100]u8{}.len) // #100
	c.compare('u16(i16_a)', size100, value_100()) // #100
	c.compare('stored u16(i16_a)', stored100, from_copy_100()) // #100
	c.check('u16(i16_b)', size101, [size101]u8{}.len, [(int(u16(i16_b)) & 1023) + 1]u8{}.len, stored101, [stored101]u8{}.len) // #101
	c.compare('u16(i16_b)', size101, value_101()) // #101
	c.compare('stored u16(i16_b)', stored101, from_copy_101()) // #101
	c.check('u16(u16_a)', size102, [size102]u8{}.len, [(int(u16(u16_a)) & 1023) + 1]u8{}.len, stored102, [stored102]u8{}.len) // #102
	c.compare('u16(u16_a)', size102, value_102()) // #102
	c.compare('stored u16(u16_a)', stored102, from_copy_102()) // #102
	c.check('u16(u16_b)', size103, [size103]u8{}.len, [(int(u16(u16_b)) & 1023) + 1]u8{}.len, stored103, [stored103]u8{}.len) // #103
	c.compare('u16(u16_b)', size103, value_103()) // #103
	c.compare('stored u16(u16_b)', stored103, from_copy_103()) // #103
	c.check('u16(i32_a)', size104, [size104]u8{}.len, [(int(u16(i32_a)) & 1023) + 1]u8{}.len, stored104, [stored104]u8{}.len) // #104
	c.compare('u16(i32_a)', size104, value_104()) // #104
	c.compare('stored u16(i32_a)', stored104, from_copy_104()) // #104
	c.check('u16(i32_b)', size105, [size105]u8{}.len, [(int(u16(i32_b)) & 1023) + 1]u8{}.len, stored105, [stored105]u8{}.len) // #105
	c.compare('u16(i32_b)', size105, value_105()) // #105
	c.compare('stored u16(i32_b)', stored105, from_copy_105()) // #105
	c.check('u16(u32_a)', size106, [size106]u8{}.len, [(int(u16(u32_a)) & 1023) + 1]u8{}.len, stored106, [stored106]u8{}.len) // #106
	c.compare('u16(u32_a)', size106, value_106()) // #106
	c.compare('stored u16(u32_a)', stored106, from_copy_106()) // #106
	c.check('u16(u32_b)', size107, [size107]u8{}.len, [(int(u16(u32_b)) & 1023) + 1]u8{}.len, stored107, [stored107]u8{}.len) // #107
	c.compare('u16(u32_b)', size107, value_107()) // #107
	c.compare('stored u16(u32_b)', stored107, from_copy_107()) // #107
	c.check('u16(i64_a)', size108, [size108]u8{}.len, [(int(u16(i64_a)) & 1023) + 1]u8{}.len, stored108, [stored108]u8{}.len) // #108
	c.compare('u16(i64_a)', size108, value_108()) // #108
	c.compare('stored u16(i64_a)', stored108, from_copy_108()) // #108
	c.check('u16(i64_b)', size109, [size109]u8{}.len, [(int(u16(i64_b)) & 1023) + 1]u8{}.len, stored109, [stored109]u8{}.len) // #109
	c.compare('u16(i64_b)', size109, value_109()) // #109
	c.compare('stored u16(i64_b)', stored109, from_copy_109()) // #109
	c.check('u16(u64_a)', size110, [size110]u8{}.len, [(int(u16(u64_a)) & 1023) + 1]u8{}.len, stored110, [stored110]u8{}.len) // #110
	c.compare('u16(u64_a)', size110, value_110()) // #110
	c.compare('stored u16(u64_a)', stored110, from_copy_110()) // #110
	c.check('u16(u64_b)', size111, [size111]u8{}.len, [(int(u16(u64_b)) & 1023) + 1]u8{}.len, stored111, [stored111]u8{}.len) // #111
	c.compare('u16(u64_b)', size111, value_111()) // #111
	c.compare('stored u16(u64_b)', stored111, from_copy_111()) // #111
	c.check('u16(int_a)', size112, [size112]u8{}.len, [(int(u16(int_a)) & 1023) + 1]u8{}.len, stored112, [stored112]u8{}.len) // #112
	c.compare('u16(int_a)', size112, value_112()) // #112
	c.compare('stored u16(int_a)', stored112, from_copy_112()) // #112
	c.check('u16(int_b)', size113, [size113]u8{}.len, [(int(u16(int_b)) & 1023) + 1]u8{}.len, stored113, [stored113]u8{}.len) // #113
	c.compare('u16(int_b)', size113, value_113()) // #113
	c.compare('stored u16(int_b)', stored113, from_copy_113()) // #113
	c.check('u16(lit_a)', size114, [size114]u8{}.len, [(int(u16(lit_a)) & 1023) + 1]u8{}.len, stored114, [stored114]u8{}.len) // #114
	c.compare('u16(lit_a)', size114, value_114()) // #114
	c.compare('stored u16(lit_a)', stored114, from_copy_114()) // #114
	c.check('u16(lit_b)', size115, [size115]u8{}.len, [(int(u16(lit_b)) & 1023) + 1]u8{}.len, stored115, [stored115]u8{}.len) // #115
	c.compare('u16(lit_b)', size115, value_115()) // #115
	c.compare('stored u16(lit_b)', stored115, from_copy_115()) // #115
	c.check('u16(sum_a)', size116, [size116]u8{}.len, [(int(u16(sum_a)) & 1023) + 1]u8{}.len, stored116, [stored116]u8{}.len) // #116
	c.compare('u16(sum_a)', size116, value_116()) // #116
	c.compare('stored u16(sum_a)', stored116, from_copy_116()) // #116
	c.check('u16(sum_b)', size117, [size117]u8{}.len, [(int(u16(sum_b)) & 1023) + 1]u8{}.len, stored117, [stored117]u8{}.len) // #117
	c.compare('u16(sum_b)', size117, value_117()) // #117
	c.compare('stored u16(sum_b)', stored117, from_copy_117()) // #117
	c.check('u16(rune_a)', size118, [size118]u8{}.len, [(int(u16(rune_a)) & 1023) + 1]u8{}.len, stored118, [stored118]u8{}.len) // #118
	c.compare('u16(rune_a)', size118, value_118()) // #118
	c.compare('stored u16(rune_a)', stored118, from_copy_118()) // #118
	c.check('u16(rune_b)', size119, [size119]u8{}.len, [(int(u16(rune_b)) & 1023) + 1]u8{}.len, stored119, [stored119]u8{}.len) // #119
	c.compare('u16(rune_b)', size119, value_119()) // #119
	c.compare('stored u16(rune_b)', stored119, from_copy_119()) // #119
}

fn part4(mut c Counter) {
	c.check('u16(usize_a)', size120, [size120]u8{}.len, [(int(u16(usize_a)) & 1023) + 1]u8{}.len, stored120, [stored120]u8{}.len) // #120
	c.compare('u16(usize_a)', size120, value_120()) // #120
	c.compare('stored u16(usize_a)', stored120, from_copy_120()) // #120
	c.check('u16(usize_b)', size121, [size121]u8{}.len, [(int(u16(usize_b)) & 1023) + 1]u8{}.len, stored121, [stored121]u8{}.len) // #121
	c.compare('u16(usize_b)', size121, value_121()) // #121
	c.compare('stored u16(usize_b)', stored121, from_copy_121()) // #121
	c.check('u16(isize_a)', size122, [size122]u8{}.len, [(int(u16(isize_a)) & 1023) + 1]u8{}.len, stored122, [stored122]u8{}.len) // #122
	c.compare('u16(isize_a)', size122, value_122()) // #122
	c.compare('stored u16(isize_a)', stored122, from_copy_122()) // #122
	c.check('u16(isize_b)', size123, [size123]u8{}.len, [(int(u16(isize_b)) & 1023) + 1]u8{}.len, stored123, [stored123]u8{}.len) // #123
	c.compare('u16(isize_b)', size123, value_123()) // #123
	c.compare('stored u16(isize_b)', stored123, from_copy_123()) // #123
	c.check('u16(char_a)', size124, [size124]u8{}.len, [(int(u16(char_a)) & 1023) + 1]u8{}.len, stored124, [stored124]u8{}.len) // #124
	c.compare('u16(char_a)', size124, value_124()) // #124
	c.compare('stored u16(char_a)', stored124, from_copy_124()) // #124
	c.check('u16(char_b)', size125, [size125]u8{}.len, [(int(u16(char_b)) & 1023) + 1]u8{}.len, stored125, [stored125]u8{}.len) // #125
	c.compare('u16(char_b)', size125, value_125()) // #125
	c.compare('stored u16(char_b)', stored125, from_copy_125()) // #125
	c.check('u16(size_a)', size126, [size126]u8{}.len, [(int(u16(size_a)) & 1023) + 1]u8{}.len, stored126, [stored126]u8{}.len) // #126
	c.compare('u16(size_a)', size126, value_126()) // #126
	c.compare('stored u16(size_a)', stored126, from_copy_126()) // #126
	c.check('u16(size_b)', size127, [size127]u8{}.len, [(int(u16(size_b)) & 1023) + 1]u8{}.len, stored127, [stored127]u8{}.len) // #127
	c.compare('u16(size_b)', size127, value_127()) // #127
	c.compare('stored u16(size_b)', stored127, from_copy_127()) // #127
	c.check('i32(i8_a)', size128, [size128]u8{}.len, [(int(i32(i8_a)) & 1023) + 1]u8{}.len, stored128, [stored128]u8{}.len) // #128
	c.compare('i32(i8_a)', size128, value_128()) // #128
	c.compare('stored i32(i8_a)', stored128, from_copy_128()) // #128
	c.check('i32(i8_b)', size129, [size129]u8{}.len, [(int(i32(i8_b)) & 1023) + 1]u8{}.len, stored129, [stored129]u8{}.len) // #129
	c.compare('i32(i8_b)', size129, value_129()) // #129
	c.compare('stored i32(i8_b)', stored129, from_copy_129()) // #129
	c.check('i32(u8_a)', size130, [size130]u8{}.len, [(int(i32(u8_a)) & 1023) + 1]u8{}.len, stored130, [stored130]u8{}.len) // #130
	c.compare('i32(u8_a)', size130, value_130()) // #130
	c.compare('stored i32(u8_a)', stored130, from_copy_130()) // #130
	c.check('i32(u8_b)', size131, [size131]u8{}.len, [(int(i32(u8_b)) & 1023) + 1]u8{}.len, stored131, [stored131]u8{}.len) // #131
	c.compare('i32(u8_b)', size131, value_131()) // #131
	c.compare('stored i32(u8_b)', stored131, from_copy_131()) // #131
	c.check('i32(i16_a)', size132, [size132]u8{}.len, [(int(i32(i16_a)) & 1023) + 1]u8{}.len, stored132, [stored132]u8{}.len) // #132
	c.compare('i32(i16_a)', size132, value_132()) // #132
	c.compare('stored i32(i16_a)', stored132, from_copy_132()) // #132
	c.check('i32(i16_b)', size133, [size133]u8{}.len, [(int(i32(i16_b)) & 1023) + 1]u8{}.len, stored133, [stored133]u8{}.len) // #133
	c.compare('i32(i16_b)', size133, value_133()) // #133
	c.compare('stored i32(i16_b)', stored133, from_copy_133()) // #133
	c.check('i32(u16_a)', size134, [size134]u8{}.len, [(int(i32(u16_a)) & 1023) + 1]u8{}.len, stored134, [stored134]u8{}.len) // #134
	c.compare('i32(u16_a)', size134, value_134()) // #134
	c.compare('stored i32(u16_a)', stored134, from_copy_134()) // #134
	c.check('i32(u16_b)', size135, [size135]u8{}.len, [(int(i32(u16_b)) & 1023) + 1]u8{}.len, stored135, [stored135]u8{}.len) // #135
	c.compare('i32(u16_b)', size135, value_135()) // #135
	c.compare('stored i32(u16_b)', stored135, from_copy_135()) // #135
	c.check('i32(i32_a)', size136, [size136]u8{}.len, [(int(i32(i32_a)) & 1023) + 1]u8{}.len, stored136, [stored136]u8{}.len) // #136
	c.compare('i32(i32_a)', size136, value_136()) // #136
	c.compare('stored i32(i32_a)', stored136, from_copy_136()) // #136
	c.check('i32(i32_b)', size137, [size137]u8{}.len, [(int(i32(i32_b)) & 1023) + 1]u8{}.len, stored137, [stored137]u8{}.len) // #137
	c.compare('i32(i32_b)', size137, value_137()) // #137
	c.compare('stored i32(i32_b)', stored137, from_copy_137()) // #137
	c.check('i32(u32_a)', size138, [size138]u8{}.len, [(int(i32(u32_a)) & 1023) + 1]u8{}.len, stored138, [stored138]u8{}.len) // #138
	c.compare('i32(u32_a)', size138, value_138()) // #138
	c.compare('stored i32(u32_a)', stored138, from_copy_138()) // #138
	c.check('i32(u32_b)', size139, [size139]u8{}.len, [(int(i32(u32_b)) & 1023) + 1]u8{}.len, stored139, [stored139]u8{}.len) // #139
	c.compare('i32(u32_b)', size139, value_139()) // #139
	c.compare('stored i32(u32_b)', stored139, from_copy_139()) // #139
	c.check('i32(i64_a)', size140, [size140]u8{}.len, [(int(i32(i64_a)) & 1023) + 1]u8{}.len, stored140, [stored140]u8{}.len) // #140
	c.compare('i32(i64_a)', size140, value_140()) // #140
	c.compare('stored i32(i64_a)', stored140, from_copy_140()) // #140
	c.check('i32(i64_b)', size141, [size141]u8{}.len, [(int(i32(i64_b)) & 1023) + 1]u8{}.len, stored141, [stored141]u8{}.len) // #141
	c.compare('i32(i64_b)', size141, value_141()) // #141
	c.compare('stored i32(i64_b)', stored141, from_copy_141()) // #141
	c.check('i32(u64_a)', size142, [size142]u8{}.len, [(int(i32(u64_a)) & 1023) + 1]u8{}.len, stored142, [stored142]u8{}.len) // #142
	c.compare('i32(u64_a)', size142, value_142()) // #142
	c.compare('stored i32(u64_a)', stored142, from_copy_142()) // #142
	c.check('i32(u64_b)', size143, [size143]u8{}.len, [(int(i32(u64_b)) & 1023) + 1]u8{}.len, stored143, [stored143]u8{}.len) // #143
	c.compare('i32(u64_b)', size143, value_143()) // #143
	c.compare('stored i32(u64_b)', stored143, from_copy_143()) // #143
	c.check('i32(int_a)', size144, [size144]u8{}.len, [(int(i32(int_a)) & 1023) + 1]u8{}.len, stored144, [stored144]u8{}.len) // #144
	c.compare('i32(int_a)', size144, value_144()) // #144
	c.compare('stored i32(int_a)', stored144, from_copy_144()) // #144
	c.check('i32(int_b)', size145, [size145]u8{}.len, [(int(i32(int_b)) & 1023) + 1]u8{}.len, stored145, [stored145]u8{}.len) // #145
	c.compare('i32(int_b)', size145, value_145()) // #145
	c.compare('stored i32(int_b)', stored145, from_copy_145()) // #145
	c.check('i32(lit_a)', size146, [size146]u8{}.len, [(int(i32(lit_a)) & 1023) + 1]u8{}.len, stored146, [stored146]u8{}.len) // #146
	c.compare('i32(lit_a)', size146, value_146()) // #146
	c.compare('stored i32(lit_a)', stored146, from_copy_146()) // #146
	c.check('i32(lit_b)', size147, [size147]u8{}.len, [(int(i32(lit_b)) & 1023) + 1]u8{}.len, stored147, [stored147]u8{}.len) // #147
	c.compare('i32(lit_b)', size147, value_147()) // #147
	c.compare('stored i32(lit_b)', stored147, from_copy_147()) // #147
	c.check('i32(sum_a)', size148, [size148]u8{}.len, [(int(i32(sum_a)) & 1023) + 1]u8{}.len, stored148, [stored148]u8{}.len) // #148
	c.compare('i32(sum_a)', size148, value_148()) // #148
	c.compare('stored i32(sum_a)', stored148, from_copy_148()) // #148
	c.check('i32(sum_b)', size149, [size149]u8{}.len, [(int(i32(sum_b)) & 1023) + 1]u8{}.len, stored149, [stored149]u8{}.len) // #149
	c.compare('i32(sum_b)', size149, value_149()) // #149
	c.compare('stored i32(sum_b)', stored149, from_copy_149()) // #149
}

fn part5(mut c Counter) {
	c.check('i32(rune_a)', size150, [size150]u8{}.len, [(int(i32(rune_a)) & 1023) + 1]u8{}.len, stored150, [stored150]u8{}.len) // #150
	c.compare('i32(rune_a)', size150, value_150()) // #150
	c.compare('stored i32(rune_a)', stored150, from_copy_150()) // #150
	c.check('i32(rune_b)', size151, [size151]u8{}.len, [(int(i32(rune_b)) & 1023) + 1]u8{}.len, stored151, [stored151]u8{}.len) // #151
	c.compare('i32(rune_b)', size151, value_151()) // #151
	c.compare('stored i32(rune_b)', stored151, from_copy_151()) // #151
	c.check('i32(usize_a)', size152, [size152]u8{}.len, [(int(i32(usize_a)) & 1023) + 1]u8{}.len, stored152, [stored152]u8{}.len) // #152
	c.compare('i32(usize_a)', size152, value_152()) // #152
	c.compare('stored i32(usize_a)', stored152, from_copy_152()) // #152
	c.check('i32(usize_b)', size153, [size153]u8{}.len, [(int(i32(usize_b)) & 1023) + 1]u8{}.len, stored153, [stored153]u8{}.len) // #153
	c.compare('i32(usize_b)', size153, value_153()) // #153
	c.compare('stored i32(usize_b)', stored153, from_copy_153()) // #153
	c.check('i32(isize_a)', size154, [size154]u8{}.len, [(int(i32(isize_a)) & 1023) + 1]u8{}.len, stored154, [stored154]u8{}.len) // #154
	c.compare('i32(isize_a)', size154, value_154()) // #154
	c.compare('stored i32(isize_a)', stored154, from_copy_154()) // #154
	c.check('i32(isize_b)', size155, [size155]u8{}.len, [(int(i32(isize_b)) & 1023) + 1]u8{}.len, stored155, [stored155]u8{}.len) // #155
	c.compare('i32(isize_b)', size155, value_155()) // #155
	c.compare('stored i32(isize_b)', stored155, from_copy_155()) // #155
	c.check('i32(char_a)', size156, [size156]u8{}.len, [(int(i32(char_a)) & 1023) + 1]u8{}.len, stored156, [stored156]u8{}.len) // #156
	c.compare('i32(char_a)', size156, value_156()) // #156
	c.compare('stored i32(char_a)', stored156, from_copy_156()) // #156
	c.check('i32(char_b)', size157, [size157]u8{}.len, [(int(i32(char_b)) & 1023) + 1]u8{}.len, stored157, [stored157]u8{}.len) // #157
	c.compare('i32(char_b)', size157, value_157()) // #157
	c.compare('stored i32(char_b)', stored157, from_copy_157()) // #157
	c.check('i32(size_a)', size158, [size158]u8{}.len, [(int(i32(size_a)) & 1023) + 1]u8{}.len, stored158, [stored158]u8{}.len) // #158
	c.compare('i32(size_a)', size158, value_158()) // #158
	c.compare('stored i32(size_a)', stored158, from_copy_158()) // #158
	c.check('i32(size_b)', size159, [size159]u8{}.len, [(int(i32(size_b)) & 1023) + 1]u8{}.len, stored159, [stored159]u8{}.len) // #159
	c.compare('i32(size_b)', size159, value_159()) // #159
	c.compare('stored i32(size_b)', stored159, from_copy_159()) // #159
	c.check('u32(i8_a)', size160, [size160]u8{}.len, [(int(u32(i8_a)) & 1023) + 1]u8{}.len, stored160, [stored160]u8{}.len) // #160
	c.compare('u32(i8_a)', size160, value_160()) // #160
	c.compare('stored u32(i8_a)', stored160, from_copy_160()) // #160
	c.check('u32(i8_b)', size161, [size161]u8{}.len, [(int(u32(i8_b)) & 1023) + 1]u8{}.len, stored161, [stored161]u8{}.len) // #161
	c.compare('u32(i8_b)', size161, value_161()) // #161
	c.compare('stored u32(i8_b)', stored161, from_copy_161()) // #161
	c.check('u32(u8_a)', size162, [size162]u8{}.len, [(int(u32(u8_a)) & 1023) + 1]u8{}.len, stored162, [stored162]u8{}.len) // #162
	c.compare('u32(u8_a)', size162, value_162()) // #162
	c.compare('stored u32(u8_a)', stored162, from_copy_162()) // #162
	c.check('u32(u8_b)', size163, [size163]u8{}.len, [(int(u32(u8_b)) & 1023) + 1]u8{}.len, stored163, [stored163]u8{}.len) // #163
	c.compare('u32(u8_b)', size163, value_163()) // #163
	c.compare('stored u32(u8_b)', stored163, from_copy_163()) // #163
	c.check('u32(i16_a)', size164, [size164]u8{}.len, [(int(u32(i16_a)) & 1023) + 1]u8{}.len, stored164, [stored164]u8{}.len) // #164
	c.compare('u32(i16_a)', size164, value_164()) // #164
	c.compare('stored u32(i16_a)', stored164, from_copy_164()) // #164
	c.check('u32(i16_b)', size165, [size165]u8{}.len, [(int(u32(i16_b)) & 1023) + 1]u8{}.len, stored165, [stored165]u8{}.len) // #165
	c.compare('u32(i16_b)', size165, value_165()) // #165
	c.compare('stored u32(i16_b)', stored165, from_copy_165()) // #165
	c.check('u32(u16_a)', size166, [size166]u8{}.len, [(int(u32(u16_a)) & 1023) + 1]u8{}.len, stored166, [stored166]u8{}.len) // #166
	c.compare('u32(u16_a)', size166, value_166()) // #166
	c.compare('stored u32(u16_a)', stored166, from_copy_166()) // #166
	c.check('u32(u16_b)', size167, [size167]u8{}.len, [(int(u32(u16_b)) & 1023) + 1]u8{}.len, stored167, [stored167]u8{}.len) // #167
	c.compare('u32(u16_b)', size167, value_167()) // #167
	c.compare('stored u32(u16_b)', stored167, from_copy_167()) // #167
	c.check('u32(i32_a)', size168, [size168]u8{}.len, [(int(u32(i32_a)) & 1023) + 1]u8{}.len, stored168, [stored168]u8{}.len) // #168
	c.compare('u32(i32_a)', size168, value_168()) // #168
	c.compare('stored u32(i32_a)', stored168, from_copy_168()) // #168
	c.check('u32(i32_b)', size169, [size169]u8{}.len, [(int(u32(i32_b)) & 1023) + 1]u8{}.len, stored169, [stored169]u8{}.len) // #169
	c.compare('u32(i32_b)', size169, value_169()) // #169
	c.compare('stored u32(i32_b)', stored169, from_copy_169()) // #169
	c.check('u32(u32_a)', size170, [size170]u8{}.len, [(int(u32(u32_a)) & 1023) + 1]u8{}.len, stored170, [stored170]u8{}.len) // #170
	c.compare('u32(u32_a)', size170, value_170()) // #170
	c.compare('stored u32(u32_a)', stored170, from_copy_170()) // #170
	c.check('u32(u32_b)', size171, [size171]u8{}.len, [(int(u32(u32_b)) & 1023) + 1]u8{}.len, stored171, [stored171]u8{}.len) // #171
	c.compare('u32(u32_b)', size171, value_171()) // #171
	c.compare('stored u32(u32_b)', stored171, from_copy_171()) // #171
	c.check('u32(i64_a)', size172, [size172]u8{}.len, [(int(u32(i64_a)) & 1023) + 1]u8{}.len, stored172, [stored172]u8{}.len) // #172
	c.compare('u32(i64_a)', size172, value_172()) // #172
	c.compare('stored u32(i64_a)', stored172, from_copy_172()) // #172
	c.check('u32(i64_b)', size173, [size173]u8{}.len, [(int(u32(i64_b)) & 1023) + 1]u8{}.len, stored173, [stored173]u8{}.len) // #173
	c.compare('u32(i64_b)', size173, value_173()) // #173
	c.compare('stored u32(i64_b)', stored173, from_copy_173()) // #173
	c.check('u32(u64_a)', size174, [size174]u8{}.len, [(int(u32(u64_a)) & 1023) + 1]u8{}.len, stored174, [stored174]u8{}.len) // #174
	c.compare('u32(u64_a)', size174, value_174()) // #174
	c.compare('stored u32(u64_a)', stored174, from_copy_174()) // #174
	c.check('u32(u64_b)', size175, [size175]u8{}.len, [(int(u32(u64_b)) & 1023) + 1]u8{}.len, stored175, [stored175]u8{}.len) // #175
	c.compare('u32(u64_b)', size175, value_175()) // #175
	c.compare('stored u32(u64_b)', stored175, from_copy_175()) // #175
	c.check('u32(int_a)', size176, [size176]u8{}.len, [(int(u32(int_a)) & 1023) + 1]u8{}.len, stored176, [stored176]u8{}.len) // #176
	c.compare('u32(int_a)', size176, value_176()) // #176
	c.compare('stored u32(int_a)', stored176, from_copy_176()) // #176
	c.check('u32(int_b)', size177, [size177]u8{}.len, [(int(u32(int_b)) & 1023) + 1]u8{}.len, stored177, [stored177]u8{}.len) // #177
	c.compare('u32(int_b)', size177, value_177()) // #177
	c.compare('stored u32(int_b)', stored177, from_copy_177()) // #177
	c.check('u32(lit_a)', size178, [size178]u8{}.len, [(int(u32(lit_a)) & 1023) + 1]u8{}.len, stored178, [stored178]u8{}.len) // #178
	c.compare('u32(lit_a)', size178, value_178()) // #178
	c.compare('stored u32(lit_a)', stored178, from_copy_178()) // #178
	c.check('u32(lit_b)', size179, [size179]u8{}.len, [(int(u32(lit_b)) & 1023) + 1]u8{}.len, stored179, [stored179]u8{}.len) // #179
	c.compare('u32(lit_b)', size179, value_179()) // #179
	c.compare('stored u32(lit_b)', stored179, from_copy_179()) // #179
}

fn part6(mut c Counter) {
	c.check('u32(sum_a)', size180, [size180]u8{}.len, [(int(u32(sum_a)) & 1023) + 1]u8{}.len, stored180, [stored180]u8{}.len) // #180
	c.compare('u32(sum_a)', size180, value_180()) // #180
	c.compare('stored u32(sum_a)', stored180, from_copy_180()) // #180
	c.check('u32(sum_b)', size181, [size181]u8{}.len, [(int(u32(sum_b)) & 1023) + 1]u8{}.len, stored181, [stored181]u8{}.len) // #181
	c.compare('u32(sum_b)', size181, value_181()) // #181
	c.compare('stored u32(sum_b)', stored181, from_copy_181()) // #181
	c.check('u32(rune_a)', size182, [size182]u8{}.len, [(int(u32(rune_a)) & 1023) + 1]u8{}.len, stored182, [stored182]u8{}.len) // #182
	c.compare('u32(rune_a)', size182, value_182()) // #182
	c.compare('stored u32(rune_a)', stored182, from_copy_182()) // #182
	c.check('u32(rune_b)', size183, [size183]u8{}.len, [(int(u32(rune_b)) & 1023) + 1]u8{}.len, stored183, [stored183]u8{}.len) // #183
	c.compare('u32(rune_b)', size183, value_183()) // #183
	c.compare('stored u32(rune_b)', stored183, from_copy_183()) // #183
	c.check('u32(usize_a)', size184, [size184]u8{}.len, [(int(u32(usize_a)) & 1023) + 1]u8{}.len, stored184, [stored184]u8{}.len) // #184
	c.compare('u32(usize_a)', size184, value_184()) // #184
	c.compare('stored u32(usize_a)', stored184, from_copy_184()) // #184
	c.check('u32(usize_b)', size185, [size185]u8{}.len, [(int(u32(usize_b)) & 1023) + 1]u8{}.len, stored185, [stored185]u8{}.len) // #185
	c.compare('u32(usize_b)', size185, value_185()) // #185
	c.compare('stored u32(usize_b)', stored185, from_copy_185()) // #185
	c.check('u32(isize_a)', size186, [size186]u8{}.len, [(int(u32(isize_a)) & 1023) + 1]u8{}.len, stored186, [stored186]u8{}.len) // #186
	c.compare('u32(isize_a)', size186, value_186()) // #186
	c.compare('stored u32(isize_a)', stored186, from_copy_186()) // #186
	c.check('u32(isize_b)', size187, [size187]u8{}.len, [(int(u32(isize_b)) & 1023) + 1]u8{}.len, stored187, [stored187]u8{}.len) // #187
	c.compare('u32(isize_b)', size187, value_187()) // #187
	c.compare('stored u32(isize_b)', stored187, from_copy_187()) // #187
	c.check('u32(char_a)', size188, [size188]u8{}.len, [(int(u32(char_a)) & 1023) + 1]u8{}.len, stored188, [stored188]u8{}.len) // #188
	c.compare('u32(char_a)', size188, value_188()) // #188
	c.compare('stored u32(char_a)', stored188, from_copy_188()) // #188
	c.check('u32(char_b)', size189, [size189]u8{}.len, [(int(u32(char_b)) & 1023) + 1]u8{}.len, stored189, [stored189]u8{}.len) // #189
	c.compare('u32(char_b)', size189, value_189()) // #189
	c.compare('stored u32(char_b)', stored189, from_copy_189()) // #189
	c.check('u32(size_a)', size190, [size190]u8{}.len, [(int(u32(size_a)) & 1023) + 1]u8{}.len, stored190, [stored190]u8{}.len) // #190
	c.compare('u32(size_a)', size190, value_190()) // #190
	c.compare('stored u32(size_a)', stored190, from_copy_190()) // #190
	c.check('u32(size_b)', size191, [size191]u8{}.len, [(int(u32(size_b)) & 1023) + 1]u8{}.len, stored191, [stored191]u8{}.len) // #191
	c.compare('u32(size_b)', size191, value_191()) // #191
	c.compare('stored u32(size_b)', stored191, from_copy_191()) // #191
	c.check('i64(i8_a)', size192, [size192]u8{}.len, [(int(i64(i8_a)) & 1023) + 1]u8{}.len, stored192, [stored192]u8{}.len) // #192
	c.compare('i64(i8_a)', size192, value_192()) // #192
	c.compare('stored i64(i8_a)', stored192, from_copy_192()) // #192
	c.check('i64(i8_b)', size193, [size193]u8{}.len, [(int(i64(i8_b)) & 1023) + 1]u8{}.len, stored193, [stored193]u8{}.len) // #193
	c.compare('i64(i8_b)', size193, value_193()) // #193
	c.compare('stored i64(i8_b)', stored193, from_copy_193()) // #193
	c.check('i64(u8_a)', size194, [size194]u8{}.len, [(int(i64(u8_a)) & 1023) + 1]u8{}.len, stored194, [stored194]u8{}.len) // #194
	c.compare('i64(u8_a)', size194, value_194()) // #194
	c.compare('stored i64(u8_a)', stored194, from_copy_194()) // #194
	c.check('i64(u8_b)', size195, [size195]u8{}.len, [(int(i64(u8_b)) & 1023) + 1]u8{}.len, stored195, [stored195]u8{}.len) // #195
	c.compare('i64(u8_b)', size195, value_195()) // #195
	c.compare('stored i64(u8_b)', stored195, from_copy_195()) // #195
	c.check('i64(i16_a)', size196, [size196]u8{}.len, [(int(i64(i16_a)) & 1023) + 1]u8{}.len, stored196, [stored196]u8{}.len) // #196
	c.compare('i64(i16_a)', size196, value_196()) // #196
	c.compare('stored i64(i16_a)', stored196, from_copy_196()) // #196
	c.check('i64(i16_b)', size197, [size197]u8{}.len, [(int(i64(i16_b)) & 1023) + 1]u8{}.len, stored197, [stored197]u8{}.len) // #197
	c.compare('i64(i16_b)', size197, value_197()) // #197
	c.compare('stored i64(i16_b)', stored197, from_copy_197()) // #197
	c.check('i64(u16_a)', size198, [size198]u8{}.len, [(int(i64(u16_a)) & 1023) + 1]u8{}.len, stored198, [stored198]u8{}.len) // #198
	c.compare('i64(u16_a)', size198, value_198()) // #198
	c.compare('stored i64(u16_a)', stored198, from_copy_198()) // #198
	c.check('i64(u16_b)', size199, [size199]u8{}.len, [(int(i64(u16_b)) & 1023) + 1]u8{}.len, stored199, [stored199]u8{}.len) // #199
	c.compare('i64(u16_b)', size199, value_199()) // #199
	c.compare('stored i64(u16_b)', stored199, from_copy_199()) // #199
	c.check('i64(i32_a)', size200, [size200]u8{}.len, [(int(i64(i32_a)) & 1023) + 1]u8{}.len, stored200, [stored200]u8{}.len) // #200
	c.compare('i64(i32_a)', size200, value_200()) // #200
	c.compare('stored i64(i32_a)', stored200, from_copy_200()) // #200
	c.check('i64(i32_b)', size201, [size201]u8{}.len, [(int(i64(i32_b)) & 1023) + 1]u8{}.len, stored201, [stored201]u8{}.len) // #201
	c.compare('i64(i32_b)', size201, value_201()) // #201
	c.compare('stored i64(i32_b)', stored201, from_copy_201()) // #201
	c.check('i64(u32_a)', size202, [size202]u8{}.len, [(int(i64(u32_a)) & 1023) + 1]u8{}.len, stored202, [stored202]u8{}.len) // #202
	c.compare('i64(u32_a)', size202, value_202()) // #202
	c.compare('stored i64(u32_a)', stored202, from_copy_202()) // #202
	c.check('i64(u32_b)', size203, [size203]u8{}.len, [(int(i64(u32_b)) & 1023) + 1]u8{}.len, stored203, [stored203]u8{}.len) // #203
	c.compare('i64(u32_b)', size203, value_203()) // #203
	c.compare('stored i64(u32_b)', stored203, from_copy_203()) // #203
	c.check('i64(i64_a)', size204, [size204]u8{}.len, [(int(i64(i64_a)) & 1023) + 1]u8{}.len, stored204, [stored204]u8{}.len) // #204
	c.compare('i64(i64_a)', size204, value_204()) // #204
	c.compare('stored i64(i64_a)', stored204, from_copy_204()) // #204
	c.check('i64(i64_b)', size205, [size205]u8{}.len, [(int(i64(i64_b)) & 1023) + 1]u8{}.len, stored205, [stored205]u8{}.len) // #205
	c.compare('i64(i64_b)', size205, value_205()) // #205
	c.compare('stored i64(i64_b)', stored205, from_copy_205()) // #205
	c.check('i64(u64_a)', size206, [size206]u8{}.len, [(int(i64(u64_a)) & 1023) + 1]u8{}.len, stored206, [stored206]u8{}.len) // #206
	c.compare('i64(u64_a)', size206, value_206()) // #206
	c.compare('stored i64(u64_a)', stored206, from_copy_206()) // #206
	c.check('i64(u64_b)', size207, [size207]u8{}.len, [(int(i64(u64_b)) & 1023) + 1]u8{}.len, stored207, [stored207]u8{}.len) // #207
	c.compare('i64(u64_b)', size207, value_207()) // #207
	c.compare('stored i64(u64_b)', stored207, from_copy_207()) // #207
	c.check('i64(int_a)', size208, [size208]u8{}.len, [(int(i64(int_a)) & 1023) + 1]u8{}.len, stored208, [stored208]u8{}.len) // #208
	c.compare('i64(int_a)', size208, value_208()) // #208
	c.compare('stored i64(int_a)', stored208, from_copy_208()) // #208
	c.check('i64(int_b)', size209, [size209]u8{}.len, [(int(i64(int_b)) & 1023) + 1]u8{}.len, stored209, [stored209]u8{}.len) // #209
	c.compare('i64(int_b)', size209, value_209()) // #209
	c.compare('stored i64(int_b)', stored209, from_copy_209()) // #209
}

fn part7(mut c Counter) {
	c.check('i64(lit_a)', size210, [size210]u8{}.len, [(int(i64(lit_a)) & 1023) + 1]u8{}.len, stored210, [stored210]u8{}.len) // #210
	c.compare('i64(lit_a)', size210, value_210()) // #210
	c.compare('stored i64(lit_a)', stored210, from_copy_210()) // #210
	c.check('i64(lit_b)', size211, [size211]u8{}.len, [(int(i64(lit_b)) & 1023) + 1]u8{}.len, stored211, [stored211]u8{}.len) // #211
	c.compare('i64(lit_b)', size211, value_211()) // #211
	c.compare('stored i64(lit_b)', stored211, from_copy_211()) // #211
	c.check('i64(sum_a)', size212, [size212]u8{}.len, [(int(i64(sum_a)) & 1023) + 1]u8{}.len, stored212, [stored212]u8{}.len) // #212
	c.compare('i64(sum_a)', size212, value_212()) // #212
	c.compare('stored i64(sum_a)', stored212, from_copy_212()) // #212
	c.check('i64(sum_b)', size213, [size213]u8{}.len, [(int(i64(sum_b)) & 1023) + 1]u8{}.len, stored213, [stored213]u8{}.len) // #213
	c.compare('i64(sum_b)', size213, value_213()) // #213
	c.compare('stored i64(sum_b)', stored213, from_copy_213()) // #213
	c.check('i64(rune_a)', size214, [size214]u8{}.len, [(int(i64(rune_a)) & 1023) + 1]u8{}.len, stored214, [stored214]u8{}.len) // #214
	c.compare('i64(rune_a)', size214, value_214()) // #214
	c.compare('stored i64(rune_a)', stored214, from_copy_214()) // #214
	c.check('i64(rune_b)', size215, [size215]u8{}.len, [(int(i64(rune_b)) & 1023) + 1]u8{}.len, stored215, [stored215]u8{}.len) // #215
	c.compare('i64(rune_b)', size215, value_215()) // #215
	c.compare('stored i64(rune_b)', stored215, from_copy_215()) // #215
	c.check('i64(usize_a)', size216, [size216]u8{}.len, [(int(i64(usize_a)) & 1023) + 1]u8{}.len, stored216, [stored216]u8{}.len) // #216
	c.compare('i64(usize_a)', size216, value_216()) // #216
	c.compare('stored i64(usize_a)', stored216, from_copy_216()) // #216
	c.check('i64(usize_b)', size217, [size217]u8{}.len, [(int(i64(usize_b)) & 1023) + 1]u8{}.len, stored217, [stored217]u8{}.len) // #217
	c.compare('i64(usize_b)', size217, value_217()) // #217
	c.compare('stored i64(usize_b)', stored217, from_copy_217()) // #217
	c.check('i64(isize_a)', size218, [size218]u8{}.len, [(int(i64(isize_a)) & 1023) + 1]u8{}.len, stored218, [stored218]u8{}.len) // #218
	c.compare('i64(isize_a)', size218, value_218()) // #218
	c.compare('stored i64(isize_a)', stored218, from_copy_218()) // #218
	c.check('i64(isize_b)', size219, [size219]u8{}.len, [(int(i64(isize_b)) & 1023) + 1]u8{}.len, stored219, [stored219]u8{}.len) // #219
	c.compare('i64(isize_b)', size219, value_219()) // #219
	c.compare('stored i64(isize_b)', stored219, from_copy_219()) // #219
	c.check('i64(char_a)', size220, [size220]u8{}.len, [(int(i64(char_a)) & 1023) + 1]u8{}.len, stored220, [stored220]u8{}.len) // #220
	c.compare('i64(char_a)', size220, value_220()) // #220
	c.compare('stored i64(char_a)', stored220, from_copy_220()) // #220
	c.check('i64(char_b)', size221, [size221]u8{}.len, [(int(i64(char_b)) & 1023) + 1]u8{}.len, stored221, [stored221]u8{}.len) // #221
	c.compare('i64(char_b)', size221, value_221()) // #221
	c.compare('stored i64(char_b)', stored221, from_copy_221()) // #221
	c.check('i64(size_a)', size222, [size222]u8{}.len, [(int(i64(size_a)) & 1023) + 1]u8{}.len, stored222, [stored222]u8{}.len) // #222
	c.compare('i64(size_a)', size222, value_222()) // #222
	c.compare('stored i64(size_a)', stored222, from_copy_222()) // #222
	c.check('i64(size_b)', size223, [size223]u8{}.len, [(int(i64(size_b)) & 1023) + 1]u8{}.len, stored223, [stored223]u8{}.len) // #223
	c.compare('i64(size_b)', size223, value_223()) // #223
	c.compare('stored i64(size_b)', stored223, from_copy_223()) // #223
	c.check('u64(i8_a)', size224, [size224]u8{}.len, [(int(u64(i8_a)) & 1023) + 1]u8{}.len, stored224, [stored224]u8{}.len) // #224
	c.compare('u64(i8_a)', size224, value_224()) // #224
	c.compare('stored u64(i8_a)', stored224, from_copy_224()) // #224
	c.check('u64(i8_b)', size225, [size225]u8{}.len, [(int(u64(i8_b)) & 1023) + 1]u8{}.len, stored225, [stored225]u8{}.len) // #225
	c.compare('u64(i8_b)', size225, value_225()) // #225
	c.compare('stored u64(i8_b)', stored225, from_copy_225()) // #225
	c.check('u64(u8_a)', size226, [size226]u8{}.len, [(int(u64(u8_a)) & 1023) + 1]u8{}.len, stored226, [stored226]u8{}.len) // #226
	c.compare('u64(u8_a)', size226, value_226()) // #226
	c.compare('stored u64(u8_a)', stored226, from_copy_226()) // #226
	c.check('u64(u8_b)', size227, [size227]u8{}.len, [(int(u64(u8_b)) & 1023) + 1]u8{}.len, stored227, [stored227]u8{}.len) // #227
	c.compare('u64(u8_b)', size227, value_227()) // #227
	c.compare('stored u64(u8_b)', stored227, from_copy_227()) // #227
	c.check('u64(i16_a)', size228, [size228]u8{}.len, [(int(u64(i16_a)) & 1023) + 1]u8{}.len, stored228, [stored228]u8{}.len) // #228
	c.compare('u64(i16_a)', size228, value_228()) // #228
	c.compare('stored u64(i16_a)', stored228, from_copy_228()) // #228
	c.check('u64(i16_b)', size229, [size229]u8{}.len, [(int(u64(i16_b)) & 1023) + 1]u8{}.len, stored229, [stored229]u8{}.len) // #229
	c.compare('u64(i16_b)', size229, value_229()) // #229
	c.compare('stored u64(i16_b)', stored229, from_copy_229()) // #229
	c.check('u64(u16_a)', size230, [size230]u8{}.len, [(int(u64(u16_a)) & 1023) + 1]u8{}.len, stored230, [stored230]u8{}.len) // #230
	c.compare('u64(u16_a)', size230, value_230()) // #230
	c.compare('stored u64(u16_a)', stored230, from_copy_230()) // #230
	c.check('u64(u16_b)', size231, [size231]u8{}.len, [(int(u64(u16_b)) & 1023) + 1]u8{}.len, stored231, [stored231]u8{}.len) // #231
	c.compare('u64(u16_b)', size231, value_231()) // #231
	c.compare('stored u64(u16_b)', stored231, from_copy_231()) // #231
	c.check('u64(i32_a)', size232, [size232]u8{}.len, [(int(u64(i32_a)) & 1023) + 1]u8{}.len, stored232, [stored232]u8{}.len) // #232
	c.compare('u64(i32_a)', size232, value_232()) // #232
	c.compare('stored u64(i32_a)', stored232, from_copy_232()) // #232
	c.check('u64(i32_b)', size233, [size233]u8{}.len, [(int(u64(i32_b)) & 1023) + 1]u8{}.len, stored233, [stored233]u8{}.len) // #233
	c.compare('u64(i32_b)', size233, value_233()) // #233
	c.compare('stored u64(i32_b)', stored233, from_copy_233()) // #233
	c.check('u64(u32_a)', size234, [size234]u8{}.len, [(int(u64(u32_a)) & 1023) + 1]u8{}.len, stored234, [stored234]u8{}.len) // #234
	c.compare('u64(u32_a)', size234, value_234()) // #234
	c.compare('stored u64(u32_a)', stored234, from_copy_234()) // #234
	c.check('u64(u32_b)', size235, [size235]u8{}.len, [(int(u64(u32_b)) & 1023) + 1]u8{}.len, stored235, [stored235]u8{}.len) // #235
	c.compare('u64(u32_b)', size235, value_235()) // #235
	c.compare('stored u64(u32_b)', stored235, from_copy_235()) // #235
	c.check('u64(i64_a)', size236, [size236]u8{}.len, [(int(u64(i64_a)) & 1023) + 1]u8{}.len, stored236, [stored236]u8{}.len) // #236
	c.compare('u64(i64_a)', size236, value_236()) // #236
	c.compare('stored u64(i64_a)', stored236, from_copy_236()) // #236
	c.check('u64(i64_b)', size237, [size237]u8{}.len, [(int(u64(i64_b)) & 1023) + 1]u8{}.len, stored237, [stored237]u8{}.len) // #237
	c.compare('u64(i64_b)', size237, value_237()) // #237
	c.compare('stored u64(i64_b)', stored237, from_copy_237()) // #237
	c.check('u64(u64_a)', size238, [size238]u8{}.len, [(int(u64(u64_a)) & 1023) + 1]u8{}.len, stored238, [stored238]u8{}.len) // #238
	c.compare('u64(u64_a)', size238, value_238()) // #238
	c.compare('stored u64(u64_a)', stored238, from_copy_238()) // #238
	c.check('u64(u64_b)', size239, [size239]u8{}.len, [(int(u64(u64_b)) & 1023) + 1]u8{}.len, stored239, [stored239]u8{}.len) // #239
	c.compare('u64(u64_b)', size239, value_239()) // #239
	c.compare('stored u64(u64_b)', stored239, from_copy_239()) // #239
}

fn part8(mut c Counter) {
	c.check('u64(int_a)', size240, [size240]u8{}.len, [(int(u64(int_a)) & 1023) + 1]u8{}.len, stored240, [stored240]u8{}.len) // #240
	c.compare('u64(int_a)', size240, value_240()) // #240
	c.compare('stored u64(int_a)', stored240, from_copy_240()) // #240
	c.check('u64(int_b)', size241, [size241]u8{}.len, [(int(u64(int_b)) & 1023) + 1]u8{}.len, stored241, [stored241]u8{}.len) // #241
	c.compare('u64(int_b)', size241, value_241()) // #241
	c.compare('stored u64(int_b)', stored241, from_copy_241()) // #241
	c.check('u64(lit_a)', size242, [size242]u8{}.len, [(int(u64(lit_a)) & 1023) + 1]u8{}.len, stored242, [stored242]u8{}.len) // #242
	c.compare('u64(lit_a)', size242, value_242()) // #242
	c.compare('stored u64(lit_a)', stored242, from_copy_242()) // #242
	c.check('u64(lit_b)', size243, [size243]u8{}.len, [(int(u64(lit_b)) & 1023) + 1]u8{}.len, stored243, [stored243]u8{}.len) // #243
	c.compare('u64(lit_b)', size243, value_243()) // #243
	c.compare('stored u64(lit_b)', stored243, from_copy_243()) // #243
	c.check('u64(sum_a)', size244, [size244]u8{}.len, [(int(u64(sum_a)) & 1023) + 1]u8{}.len, stored244, [stored244]u8{}.len) // #244
	c.compare('u64(sum_a)', size244, value_244()) // #244
	c.compare('stored u64(sum_a)', stored244, from_copy_244()) // #244
	c.check('u64(sum_b)', size245, [size245]u8{}.len, [(int(u64(sum_b)) & 1023) + 1]u8{}.len, stored245, [stored245]u8{}.len) // #245
	c.compare('u64(sum_b)', size245, value_245()) // #245
	c.compare('stored u64(sum_b)', stored245, from_copy_245()) // #245
	c.check('u64(rune_a)', size246, [size246]u8{}.len, [(int(u64(rune_a)) & 1023) + 1]u8{}.len, stored246, [stored246]u8{}.len) // #246
	c.compare('u64(rune_a)', size246, value_246()) // #246
	c.compare('stored u64(rune_a)', stored246, from_copy_246()) // #246
	c.check('u64(rune_b)', size247, [size247]u8{}.len, [(int(u64(rune_b)) & 1023) + 1]u8{}.len, stored247, [stored247]u8{}.len) // #247
	c.compare('u64(rune_b)', size247, value_247()) // #247
	c.compare('stored u64(rune_b)', stored247, from_copy_247()) // #247
	c.check('u64(usize_a)', size248, [size248]u8{}.len, [(int(u64(usize_a)) & 1023) + 1]u8{}.len, stored248, [stored248]u8{}.len) // #248
	c.compare('u64(usize_a)', size248, value_248()) // #248
	c.compare('stored u64(usize_a)', stored248, from_copy_248()) // #248
	c.check('u64(usize_b)', size249, [size249]u8{}.len, [(int(u64(usize_b)) & 1023) + 1]u8{}.len, stored249, [stored249]u8{}.len) // #249
	c.compare('u64(usize_b)', size249, value_249()) // #249
	c.compare('stored u64(usize_b)', stored249, from_copy_249()) // #249
	c.check('u64(isize_a)', size250, [size250]u8{}.len, [(int(u64(isize_a)) & 1023) + 1]u8{}.len, stored250, [stored250]u8{}.len) // #250
	c.compare('u64(isize_a)', size250, value_250()) // #250
	c.compare('stored u64(isize_a)', stored250, from_copy_250()) // #250
	c.check('u64(isize_b)', size251, [size251]u8{}.len, [(int(u64(isize_b)) & 1023) + 1]u8{}.len, stored251, [stored251]u8{}.len) // #251
	c.compare('u64(isize_b)', size251, value_251()) // #251
	c.compare('stored u64(isize_b)', stored251, from_copy_251()) // #251
	c.check('u64(char_a)', size252, [size252]u8{}.len, [(int(u64(char_a)) & 1023) + 1]u8{}.len, stored252, [stored252]u8{}.len) // #252
	c.compare('u64(char_a)', size252, value_252()) // #252
	c.compare('stored u64(char_a)', stored252, from_copy_252()) // #252
	c.check('u64(char_b)', size253, [size253]u8{}.len, [(int(u64(char_b)) & 1023) + 1]u8{}.len, stored253, [stored253]u8{}.len) // #253
	c.compare('u64(char_b)', size253, value_253()) // #253
	c.compare('stored u64(char_b)', stored253, from_copy_253()) // #253
	c.check('u64(size_a)', size254, [size254]u8{}.len, [(int(u64(size_a)) & 1023) + 1]u8{}.len, stored254, [stored254]u8{}.len) // #254
	c.compare('u64(size_a)', size254, value_254()) // #254
	c.compare('stored u64(size_a)', stored254, from_copy_254()) // #254
	c.check('u64(size_b)', size255, [size255]u8{}.len, [(int(u64(size_b)) & 1023) + 1]u8{}.len, stored255, [stored255]u8{}.len) // #255
	c.compare('u64(size_b)', size255, value_255()) // #255
	c.compare('stored u64(size_b)', stored255, from_copy_255()) // #255
	c.check('int(i8_a)', size256, [size256]u8{}.len, [(int(int(i8_a)) & 1023) + 1]u8{}.len, stored256, [stored256]u8{}.len) // #256
	c.compare('int(i8_a)', size256, value_256()) // #256
	c.compare('stored int(i8_a)', stored256, from_copy_256()) // #256
	c.check('int(i8_b)', size257, [size257]u8{}.len, [(int(int(i8_b)) & 1023) + 1]u8{}.len, stored257, [stored257]u8{}.len) // #257
	c.compare('int(i8_b)', size257, value_257()) // #257
	c.compare('stored int(i8_b)', stored257, from_copy_257()) // #257
	c.check('int(u8_a)', size258, [size258]u8{}.len, [(int(int(u8_a)) & 1023) + 1]u8{}.len, stored258, [stored258]u8{}.len) // #258
	c.compare('int(u8_a)', size258, value_258()) // #258
	c.compare('stored int(u8_a)', stored258, from_copy_258()) // #258
	c.check('int(u8_b)', size259, [size259]u8{}.len, [(int(int(u8_b)) & 1023) + 1]u8{}.len, stored259, [stored259]u8{}.len) // #259
	c.compare('int(u8_b)', size259, value_259()) // #259
	c.compare('stored int(u8_b)', stored259, from_copy_259()) // #259
	c.check('int(i16_a)', size260, [size260]u8{}.len, [(int(int(i16_a)) & 1023) + 1]u8{}.len, stored260, [stored260]u8{}.len) // #260
	c.compare('int(i16_a)', size260, value_260()) // #260
	c.compare('stored int(i16_a)', stored260, from_copy_260()) // #260
	c.check('int(i16_b)', size261, [size261]u8{}.len, [(int(int(i16_b)) & 1023) + 1]u8{}.len, stored261, [stored261]u8{}.len) // #261
	c.compare('int(i16_b)', size261, value_261()) // #261
	c.compare('stored int(i16_b)', stored261, from_copy_261()) // #261
	c.check('int(u16_a)', size262, [size262]u8{}.len, [(int(int(u16_a)) & 1023) + 1]u8{}.len, stored262, [stored262]u8{}.len) // #262
	c.compare('int(u16_a)', size262, value_262()) // #262
	c.compare('stored int(u16_a)', stored262, from_copy_262()) // #262
	c.check('int(u16_b)', size263, [size263]u8{}.len, [(int(int(u16_b)) & 1023) + 1]u8{}.len, stored263, [stored263]u8{}.len) // #263
	c.compare('int(u16_b)', size263, value_263()) // #263
	c.compare('stored int(u16_b)', stored263, from_copy_263()) // #263
	c.check('int(i32_a)', size264, [size264]u8{}.len, [(int(int(i32_a)) & 1023) + 1]u8{}.len, stored264, [stored264]u8{}.len) // #264
	c.compare('int(i32_a)', size264, value_264()) // #264
	c.compare('stored int(i32_a)', stored264, from_copy_264()) // #264
	c.check('int(i32_b)', size265, [size265]u8{}.len, [(int(int(i32_b)) & 1023) + 1]u8{}.len, stored265, [stored265]u8{}.len) // #265
	c.compare('int(i32_b)', size265, value_265()) // #265
	c.compare('stored int(i32_b)', stored265, from_copy_265()) // #265
	c.check('int(u32_a)', size266, [size266]u8{}.len, [(int(int(u32_a)) & 1023) + 1]u8{}.len, stored266, [stored266]u8{}.len) // #266
	c.compare('int(u32_a)', size266, value_266()) // #266
	c.compare('stored int(u32_a)', stored266, from_copy_266()) // #266
	c.check('int(u32_b)', size267, [size267]u8{}.len, [(int(int(u32_b)) & 1023) + 1]u8{}.len, stored267, [stored267]u8{}.len) // #267
	c.compare('int(u32_b)', size267, value_267()) // #267
	c.compare('stored int(u32_b)', stored267, from_copy_267()) // #267
	c.check('int(i64_a)', size268, [size268]u8{}.len, [(int(int(i64_a)) & 1023) + 1]u8{}.len, stored268, [stored268]u8{}.len) // #268
	c.compare('int(i64_a)', size268, value_268()) // #268
	c.compare('stored int(i64_a)', stored268, from_copy_268()) // #268
	c.check('int(i64_b)', size269, [size269]u8{}.len, [(int(int(i64_b)) & 1023) + 1]u8{}.len, stored269, [stored269]u8{}.len) // #269
	c.compare('int(i64_b)', size269, value_269()) // #269
	c.compare('stored int(i64_b)', stored269, from_copy_269()) // #269
}

fn part9(mut c Counter) {
	c.check('int(u64_a)', size270, [size270]u8{}.len, [(int(int(u64_a)) & 1023) + 1]u8{}.len, stored270, [stored270]u8{}.len) // #270
	c.compare('int(u64_a)', size270, value_270()) // #270
	c.compare('stored int(u64_a)', stored270, from_copy_270()) // #270
	c.check('int(u64_b)', size271, [size271]u8{}.len, [(int(int(u64_b)) & 1023) + 1]u8{}.len, stored271, [stored271]u8{}.len) // #271
	c.compare('int(u64_b)', size271, value_271()) // #271
	c.compare('stored int(u64_b)', stored271, from_copy_271()) // #271
	c.check('int(int_a)', size272, [size272]u8{}.len, [(int(int(int_a)) & 1023) + 1]u8{}.len, stored272, [stored272]u8{}.len) // #272
	c.compare('int(int_a)', size272, value_272()) // #272
	c.compare('stored int(int_a)', stored272, from_copy_272()) // #272
	c.check('int(int_b)', size273, [size273]u8{}.len, [(int(int(int_b)) & 1023) + 1]u8{}.len, stored273, [stored273]u8{}.len) // #273
	c.compare('int(int_b)', size273, value_273()) // #273
	c.compare('stored int(int_b)', stored273, from_copy_273()) // #273
	c.check('int(lit_a)', size274, [size274]u8{}.len, [(int(int(lit_a)) & 1023) + 1]u8{}.len, stored274, [stored274]u8{}.len) // #274
	c.compare('int(lit_a)', size274, value_274()) // #274
	c.compare('stored int(lit_a)', stored274, from_copy_274()) // #274
	c.check('int(lit_b)', size275, [size275]u8{}.len, [(int(int(lit_b)) & 1023) + 1]u8{}.len, stored275, [stored275]u8{}.len) // #275
	c.compare('int(lit_b)', size275, value_275()) // #275
	c.compare('stored int(lit_b)', stored275, from_copy_275()) // #275
	c.check('int(sum_a)', size276, [size276]u8{}.len, [(int(int(sum_a)) & 1023) + 1]u8{}.len, stored276, [stored276]u8{}.len) // #276
	c.compare('int(sum_a)', size276, value_276()) // #276
	c.compare('stored int(sum_a)', stored276, from_copy_276()) // #276
	c.check('int(sum_b)', size277, [size277]u8{}.len, [(int(int(sum_b)) & 1023) + 1]u8{}.len, stored277, [stored277]u8{}.len) // #277
	c.compare('int(sum_b)', size277, value_277()) // #277
	c.compare('stored int(sum_b)', stored277, from_copy_277()) // #277
	c.check('int(rune_a)', size278, [size278]u8{}.len, [(int(int(rune_a)) & 1023) + 1]u8{}.len, stored278, [stored278]u8{}.len) // #278
	c.compare('int(rune_a)', size278, value_278()) // #278
	c.compare('stored int(rune_a)', stored278, from_copy_278()) // #278
	c.check('int(rune_b)', size279, [size279]u8{}.len, [(int(int(rune_b)) & 1023) + 1]u8{}.len, stored279, [stored279]u8{}.len) // #279
	c.compare('int(rune_b)', size279, value_279()) // #279
	c.compare('stored int(rune_b)', stored279, from_copy_279()) // #279
	c.check('int(usize_a)', size280, [size280]u8{}.len, [(int(int(usize_a)) & 1023) + 1]u8{}.len, stored280, [stored280]u8{}.len) // #280
	c.compare('int(usize_a)', size280, value_280()) // #280
	c.compare('stored int(usize_a)', stored280, from_copy_280()) // #280
	c.check('int(usize_b)', size281, [size281]u8{}.len, [(int(int(usize_b)) & 1023) + 1]u8{}.len, stored281, [stored281]u8{}.len) // #281
	c.compare('int(usize_b)', size281, value_281()) // #281
	c.compare('stored int(usize_b)', stored281, from_copy_281()) // #281
	c.check('int(isize_a)', size282, [size282]u8{}.len, [(int(int(isize_a)) & 1023) + 1]u8{}.len, stored282, [stored282]u8{}.len) // #282
	c.compare('int(isize_a)', size282, value_282()) // #282
	c.compare('stored int(isize_a)', stored282, from_copy_282()) // #282
	c.check('int(isize_b)', size283, [size283]u8{}.len, [(int(int(isize_b)) & 1023) + 1]u8{}.len, stored283, [stored283]u8{}.len) // #283
	c.compare('int(isize_b)', size283, value_283()) // #283
	c.compare('stored int(isize_b)', stored283, from_copy_283()) // #283
	c.check('int(char_a)', size284, [size284]u8{}.len, [(int(int(char_a)) & 1023) + 1]u8{}.len, stored284, [stored284]u8{}.len) // #284
	c.compare('int(char_a)', size284, value_284()) // #284
	c.compare('stored int(char_a)', stored284, from_copy_284()) // #284
	c.check('int(char_b)', size285, [size285]u8{}.len, [(int(int(char_b)) & 1023) + 1]u8{}.len, stored285, [stored285]u8{}.len) // #285
	c.compare('int(char_b)', size285, value_285()) // #285
	c.compare('stored int(char_b)', stored285, from_copy_285()) // #285
	c.check('int(size_a)', size286, [size286]u8{}.len, [(int(int(size_a)) & 1023) + 1]u8{}.len, stored286, [stored286]u8{}.len) // #286
	c.compare('int(size_a)', size286, value_286()) // #286
	c.compare('stored int(size_a)', stored286, from_copy_286()) // #286
	c.check('int(size_b)', size287, [size287]u8{}.len, [(int(int(size_b)) & 1023) + 1]u8{}.len, stored287, [stored287]u8{}.len) // #287
	c.compare('int(size_b)', size287, value_287()) // #287
	c.compare('stored int(size_b)', stored287, from_copy_287()) // #287
	c.check('rune(i8_a)', size288, [size288]u8{}.len, [(int(rune(i8_a)) & 1023) + 1]u8{}.len, stored288, [stored288]u8{}.len) // #288
	c.compare('rune(i8_a)', size288, value_288()) // #288
	c.compare('stored rune(i8_a)', stored288, from_copy_288()) // #288
	c.check('rune(i8_b)', size289, [size289]u8{}.len, [(int(rune(i8_b)) & 1023) + 1]u8{}.len, stored289, [stored289]u8{}.len) // #289
	c.compare('rune(i8_b)', size289, value_289()) // #289
	c.compare('stored rune(i8_b)', stored289, from_copy_289()) // #289
	c.check('rune(u8_a)', size290, [size290]u8{}.len, [(int(rune(u8_a)) & 1023) + 1]u8{}.len, stored290, [stored290]u8{}.len) // #290
	c.compare('rune(u8_a)', size290, value_290()) // #290
	c.compare('stored rune(u8_a)', stored290, from_copy_290()) // #290
	c.check('rune(u8_b)', size291, [size291]u8{}.len, [(int(rune(u8_b)) & 1023) + 1]u8{}.len, stored291, [stored291]u8{}.len) // #291
	c.compare('rune(u8_b)', size291, value_291()) // #291
	c.compare('stored rune(u8_b)', stored291, from_copy_291()) // #291
	c.check('rune(i16_a)', size292, [size292]u8{}.len, [(int(rune(i16_a)) & 1023) + 1]u8{}.len, stored292, [stored292]u8{}.len) // #292
	c.compare('rune(i16_a)', size292, value_292()) // #292
	c.compare('stored rune(i16_a)', stored292, from_copy_292()) // #292
	c.check('rune(i16_b)', size293, [size293]u8{}.len, [(int(rune(i16_b)) & 1023) + 1]u8{}.len, stored293, [stored293]u8{}.len) // #293
	c.compare('rune(i16_b)', size293, value_293()) // #293
	c.compare('stored rune(i16_b)', stored293, from_copy_293()) // #293
	c.check('rune(u16_a)', size294, [size294]u8{}.len, [(int(rune(u16_a)) & 1023) + 1]u8{}.len, stored294, [stored294]u8{}.len) // #294
	c.compare('rune(u16_a)', size294, value_294()) // #294
	c.compare('stored rune(u16_a)', stored294, from_copy_294()) // #294
	c.check('rune(u16_b)', size295, [size295]u8{}.len, [(int(rune(u16_b)) & 1023) + 1]u8{}.len, stored295, [stored295]u8{}.len) // #295
	c.compare('rune(u16_b)', size295, value_295()) // #295
	c.compare('stored rune(u16_b)', stored295, from_copy_295()) // #295
	c.check('rune(i32_a)', size296, [size296]u8{}.len, [(int(rune(i32_a)) & 1023) + 1]u8{}.len, stored296, [stored296]u8{}.len) // #296
	c.compare('rune(i32_a)', size296, value_296()) // #296
	c.compare('stored rune(i32_a)', stored296, from_copy_296()) // #296
	c.check('rune(i32_b)', size297, [size297]u8{}.len, [(int(rune(i32_b)) & 1023) + 1]u8{}.len, stored297, [stored297]u8{}.len) // #297
	c.compare('rune(i32_b)', size297, value_297()) // #297
	c.compare('stored rune(i32_b)', stored297, from_copy_297()) // #297
	c.check('rune(u32_a)', size298, [size298]u8{}.len, [(int(rune(u32_a)) & 1023) + 1]u8{}.len, stored298, [stored298]u8{}.len) // #298
	c.compare('rune(u32_a)', size298, value_298()) // #298
	c.compare('stored rune(u32_a)', stored298, from_copy_298()) // #298
	c.check('rune(u32_b)', size299, [size299]u8{}.len, [(int(rune(u32_b)) & 1023) + 1]u8{}.len, stored299, [stored299]u8{}.len) // #299
	c.compare('rune(u32_b)', size299, value_299()) // #299
	c.compare('stored rune(u32_b)', stored299, from_copy_299()) // #299
}

fn part10(mut c Counter) {
	c.check('rune(i64_a)', size300, [size300]u8{}.len, [(int(rune(i64_a)) & 1023) + 1]u8{}.len, stored300, [stored300]u8{}.len) // #300
	c.compare('rune(i64_a)', size300, value_300()) // #300
	c.compare('stored rune(i64_a)', stored300, from_copy_300()) // #300
	c.check('rune(i64_b)', size301, [size301]u8{}.len, [(int(rune(i64_b)) & 1023) + 1]u8{}.len, stored301, [stored301]u8{}.len) // #301
	c.compare('rune(i64_b)', size301, value_301()) // #301
	c.compare('stored rune(i64_b)', stored301, from_copy_301()) // #301
	c.check('rune(u64_a)', size302, [size302]u8{}.len, [(int(rune(u64_a)) & 1023) + 1]u8{}.len, stored302, [stored302]u8{}.len) // #302
	c.compare('rune(u64_a)', size302, value_302()) // #302
	c.compare('stored rune(u64_a)', stored302, from_copy_302()) // #302
	c.check('rune(u64_b)', size303, [size303]u8{}.len, [(int(rune(u64_b)) & 1023) + 1]u8{}.len, stored303, [stored303]u8{}.len) // #303
	c.compare('rune(u64_b)', size303, value_303()) // #303
	c.compare('stored rune(u64_b)', stored303, from_copy_303()) // #303
	c.check('rune(int_a)', size304, [size304]u8{}.len, [(int(rune(int_a)) & 1023) + 1]u8{}.len, stored304, [stored304]u8{}.len) // #304
	c.compare('rune(int_a)', size304, value_304()) // #304
	c.compare('stored rune(int_a)', stored304, from_copy_304()) // #304
	c.check('rune(int_b)', size305, [size305]u8{}.len, [(int(rune(int_b)) & 1023) + 1]u8{}.len, stored305, [stored305]u8{}.len) // #305
	c.compare('rune(int_b)', size305, value_305()) // #305
	c.compare('stored rune(int_b)', stored305, from_copy_305()) // #305
	c.check('rune(lit_a)', size306, [size306]u8{}.len, [(int(rune(lit_a)) & 1023) + 1]u8{}.len, stored306, [stored306]u8{}.len) // #306
	c.compare('rune(lit_a)', size306, value_306()) // #306
	c.compare('stored rune(lit_a)', stored306, from_copy_306()) // #306
	c.check('rune(lit_b)', size307, [size307]u8{}.len, [(int(rune(lit_b)) & 1023) + 1]u8{}.len, stored307, [stored307]u8{}.len) // #307
	c.compare('rune(lit_b)', size307, value_307()) // #307
	c.compare('stored rune(lit_b)', stored307, from_copy_307()) // #307
	c.check('rune(sum_a)', size308, [size308]u8{}.len, [(int(rune(sum_a)) & 1023) + 1]u8{}.len, stored308, [stored308]u8{}.len) // #308
	c.compare('rune(sum_a)', size308, value_308()) // #308
	c.compare('stored rune(sum_a)', stored308, from_copy_308()) // #308
	c.check('rune(sum_b)', size309, [size309]u8{}.len, [(int(rune(sum_b)) & 1023) + 1]u8{}.len, stored309, [stored309]u8{}.len) // #309
	c.compare('rune(sum_b)', size309, value_309()) // #309
	c.compare('stored rune(sum_b)', stored309, from_copy_309()) // #309
	c.check('rune(rune_a)', size310, [size310]u8{}.len, [(int(rune(rune_a)) & 1023) + 1]u8{}.len, stored310, [stored310]u8{}.len) // #310
	c.compare('rune(rune_a)', size310, value_310()) // #310
	c.compare('stored rune(rune_a)', stored310, from_copy_310()) // #310
	c.check('rune(rune_b)', size311, [size311]u8{}.len, [(int(rune(rune_b)) & 1023) + 1]u8{}.len, stored311, [stored311]u8{}.len) // #311
	c.compare('rune(rune_b)', size311, value_311()) // #311
	c.compare('stored rune(rune_b)', stored311, from_copy_311()) // #311
	c.check('rune(usize_a)', size312, [size312]u8{}.len, [(int(rune(usize_a)) & 1023) + 1]u8{}.len, stored312, [stored312]u8{}.len) // #312
	c.compare('rune(usize_a)', size312, value_312()) // #312
	c.compare('stored rune(usize_a)', stored312, from_copy_312()) // #312
	c.check('rune(usize_b)', size313, [size313]u8{}.len, [(int(rune(usize_b)) & 1023) + 1]u8{}.len, stored313, [stored313]u8{}.len) // #313
	c.compare('rune(usize_b)', size313, value_313()) // #313
	c.compare('stored rune(usize_b)', stored313, from_copy_313()) // #313
	c.check('rune(isize_a)', size314, [size314]u8{}.len, [(int(rune(isize_a)) & 1023) + 1]u8{}.len, stored314, [stored314]u8{}.len) // #314
	c.compare('rune(isize_a)', size314, value_314()) // #314
	c.compare('stored rune(isize_a)', stored314, from_copy_314()) // #314
	c.check('rune(isize_b)', size315, [size315]u8{}.len, [(int(rune(isize_b)) & 1023) + 1]u8{}.len, stored315, [stored315]u8{}.len) // #315
	c.compare('rune(isize_b)', size315, value_315()) // #315
	c.compare('stored rune(isize_b)', stored315, from_copy_315()) // #315
	c.check('rune(char_a)', size316, [size316]u8{}.len, [(int(rune(char_a)) & 1023) + 1]u8{}.len, stored316, [stored316]u8{}.len) // #316
	c.compare('rune(char_a)', size316, value_316()) // #316
	c.compare('stored rune(char_a)', stored316, from_copy_316()) // #316
	c.check('rune(char_b)', size317, [size317]u8{}.len, [(int(rune(char_b)) & 1023) + 1]u8{}.len, stored317, [stored317]u8{}.len) // #317
	c.compare('rune(char_b)', size317, value_317()) // #317
	c.compare('stored rune(char_b)', stored317, from_copy_317()) // #317
	c.check('rune(size_a)', size318, [size318]u8{}.len, [(int(rune(size_a)) & 1023) + 1]u8{}.len, stored318, [stored318]u8{}.len) // #318
	c.compare('rune(size_a)', size318, value_318()) // #318
	c.compare('stored rune(size_a)', stored318, from_copy_318()) // #318
	c.check('rune(size_b)', size319, [size319]u8{}.len, [(int(rune(size_b)) & 1023) + 1]u8{}.len, stored319, [stored319]u8{}.len) // #319
	c.compare('rune(size_b)', size319, value_319()) // #319
	c.compare('stored rune(size_b)', stored319, from_copy_319()) // #319
	c.check('usize(i8_a)', size320, [size320]u8{}.len, [(int(usize(i8_a)) & 1023) + 1]u8{}.len, stored320, [stored320]u8{}.len) // #320
	c.compare('usize(i8_a)', size320, value_320()) // #320
	c.compare('stored usize(i8_a)', stored320, from_copy_320()) // #320
	c.check('usize(i8_b)', size321, [size321]u8{}.len, [(int(usize(i8_b)) & 1023) + 1]u8{}.len, stored321, [stored321]u8{}.len) // #321
	c.compare('usize(i8_b)', size321, value_321()) // #321
	c.compare('stored usize(i8_b)', stored321, from_copy_321()) // #321
	c.check('usize(u8_a)', size322, [size322]u8{}.len, [(int(usize(u8_a)) & 1023) + 1]u8{}.len, stored322, [stored322]u8{}.len) // #322
	c.compare('usize(u8_a)', size322, value_322()) // #322
	c.compare('stored usize(u8_a)', stored322, from_copy_322()) // #322
	c.check('usize(u8_b)', size323, [size323]u8{}.len, [(int(usize(u8_b)) & 1023) + 1]u8{}.len, stored323, [stored323]u8{}.len) // #323
	c.compare('usize(u8_b)', size323, value_323()) // #323
	c.compare('stored usize(u8_b)', stored323, from_copy_323()) // #323
	c.check('usize(i16_a)', size324, [size324]u8{}.len, [(int(usize(i16_a)) & 1023) + 1]u8{}.len, stored324, [stored324]u8{}.len) // #324
	c.compare('usize(i16_a)', size324, value_324()) // #324
	c.compare('stored usize(i16_a)', stored324, from_copy_324()) // #324
	c.check('usize(i16_b)', size325, [size325]u8{}.len, [(int(usize(i16_b)) & 1023) + 1]u8{}.len, stored325, [stored325]u8{}.len) // #325
	c.compare('usize(i16_b)', size325, value_325()) // #325
	c.compare('stored usize(i16_b)', stored325, from_copy_325()) // #325
	c.check('usize(u16_a)', size326, [size326]u8{}.len, [(int(usize(u16_a)) & 1023) + 1]u8{}.len, stored326, [stored326]u8{}.len) // #326
	c.compare('usize(u16_a)', size326, value_326()) // #326
	c.compare('stored usize(u16_a)', stored326, from_copy_326()) // #326
	c.check('usize(u16_b)', size327, [size327]u8{}.len, [(int(usize(u16_b)) & 1023) + 1]u8{}.len, stored327, [stored327]u8{}.len) // #327
	c.compare('usize(u16_b)', size327, value_327()) // #327
	c.compare('stored usize(u16_b)', stored327, from_copy_327()) // #327
	c.check('usize(i32_a)', size328, [size328]u8{}.len, [(int(usize(i32_a)) & 1023) + 1]u8{}.len, stored328, [stored328]u8{}.len) // #328
	c.compare('usize(i32_a)', size328, value_328()) // #328
	c.compare('stored usize(i32_a)', stored328, from_copy_328()) // #328
	c.check('usize(i32_b)', size329, [size329]u8{}.len, [(int(usize(i32_b)) & 1023) + 1]u8{}.len, stored329, [stored329]u8{}.len) // #329
	c.compare('usize(i32_b)', size329, value_329()) // #329
	c.compare('stored usize(i32_b)', stored329, from_copy_329()) // #329
}

fn part11(mut c Counter) {
	c.check('usize(u32_a)', size330, [size330]u8{}.len, [(int(usize(u32_a)) & 1023) + 1]u8{}.len, stored330, [stored330]u8{}.len) // #330
	c.compare('usize(u32_a)', size330, value_330()) // #330
	c.compare('stored usize(u32_a)', stored330, from_copy_330()) // #330
	c.check('usize(u32_b)', size331, [size331]u8{}.len, [(int(usize(u32_b)) & 1023) + 1]u8{}.len, stored331, [stored331]u8{}.len) // #331
	c.compare('usize(u32_b)', size331, value_331()) // #331
	c.compare('stored usize(u32_b)', stored331, from_copy_331()) // #331
	c.check('usize(i64_a)', size332, [size332]u8{}.len, [(int(usize(i64_a)) & 1023) + 1]u8{}.len, stored332, [stored332]u8{}.len) // #332
	c.compare('usize(i64_a)', size332, value_332()) // #332
	c.compare('stored usize(i64_a)', stored332, from_copy_332()) // #332
	c.check('usize(i64_b)', size333, [size333]u8{}.len, [(int(usize(i64_b)) & 1023) + 1]u8{}.len, stored333, [stored333]u8{}.len) // #333
	c.compare('usize(i64_b)', size333, value_333()) // #333
	c.compare('stored usize(i64_b)', stored333, from_copy_333()) // #333
	c.check('usize(u64_a)', size334, [size334]u8{}.len, [(int(usize(u64_a)) & 1023) + 1]u8{}.len, stored334, [stored334]u8{}.len) // #334
	c.compare('usize(u64_a)', size334, value_334()) // #334
	c.compare('stored usize(u64_a)', stored334, from_copy_334()) // #334
	c.check('usize(u64_b)', size335, [size335]u8{}.len, [(int(usize(u64_b)) & 1023) + 1]u8{}.len, stored335, [stored335]u8{}.len) // #335
	c.compare('usize(u64_b)', size335, value_335()) // #335
	c.compare('stored usize(u64_b)', stored335, from_copy_335()) // #335
	c.check('usize(int_a)', size336, [size336]u8{}.len, [(int(usize(int_a)) & 1023) + 1]u8{}.len, stored336, [stored336]u8{}.len) // #336
	c.compare('usize(int_a)', size336, value_336()) // #336
	c.compare('stored usize(int_a)', stored336, from_copy_336()) // #336
	c.check('usize(int_b)', size337, [size337]u8{}.len, [(int(usize(int_b)) & 1023) + 1]u8{}.len, stored337, [stored337]u8{}.len) // #337
	c.compare('usize(int_b)', size337, value_337()) // #337
	c.compare('stored usize(int_b)', stored337, from_copy_337()) // #337
	c.check('usize(lit_a)', size338, [size338]u8{}.len, [(int(usize(lit_a)) & 1023) + 1]u8{}.len, stored338, [stored338]u8{}.len) // #338
	c.compare('usize(lit_a)', size338, value_338()) // #338
	c.compare('stored usize(lit_a)', stored338, from_copy_338()) // #338
	c.check('usize(lit_b)', size339, [size339]u8{}.len, [(int(usize(lit_b)) & 1023) + 1]u8{}.len, stored339, [stored339]u8{}.len) // #339
	c.compare('usize(lit_b)', size339, value_339()) // #339
	c.compare('stored usize(lit_b)', stored339, from_copy_339()) // #339
	c.check('usize(sum_a)', size340, [size340]u8{}.len, [(int(usize(sum_a)) & 1023) + 1]u8{}.len, stored340, [stored340]u8{}.len) // #340
	c.compare('usize(sum_a)', size340, value_340()) // #340
	c.compare('stored usize(sum_a)', stored340, from_copy_340()) // #340
	c.check('usize(sum_b)', size341, [size341]u8{}.len, [(int(usize(sum_b)) & 1023) + 1]u8{}.len, stored341, [stored341]u8{}.len) // #341
	c.compare('usize(sum_b)', size341, value_341()) // #341
	c.compare('stored usize(sum_b)', stored341, from_copy_341()) // #341
	c.check('usize(rune_a)', size342, [size342]u8{}.len, [(int(usize(rune_a)) & 1023) + 1]u8{}.len, stored342, [stored342]u8{}.len) // #342
	c.compare('usize(rune_a)', size342, value_342()) // #342
	c.compare('stored usize(rune_a)', stored342, from_copy_342()) // #342
	c.check('usize(rune_b)', size343, [size343]u8{}.len, [(int(usize(rune_b)) & 1023) + 1]u8{}.len, stored343, [stored343]u8{}.len) // #343
	c.compare('usize(rune_b)', size343, value_343()) // #343
	c.compare('stored usize(rune_b)', stored343, from_copy_343()) // #343
	c.check('usize(usize_a)', size344, [size344]u8{}.len, [(int(usize(usize_a)) & 1023) + 1]u8{}.len, stored344, [stored344]u8{}.len) // #344
	c.compare('usize(usize_a)', size344, value_344()) // #344
	c.compare('stored usize(usize_a)', stored344, from_copy_344()) // #344
	c.check('usize(usize_b)', size345, [size345]u8{}.len, [(int(usize(usize_b)) & 1023) + 1]u8{}.len, stored345, [stored345]u8{}.len) // #345
	c.compare('usize(usize_b)', size345, value_345()) // #345
	c.compare('stored usize(usize_b)', stored345, from_copy_345()) // #345
	c.check('usize(isize_a)', size346, [size346]u8{}.len, [(int(usize(isize_a)) & 1023) + 1]u8{}.len, stored346, [stored346]u8{}.len) // #346
	c.compare('usize(isize_a)', size346, value_346()) // #346
	c.compare('stored usize(isize_a)', stored346, from_copy_346()) // #346
	c.check('usize(isize_b)', size347, [size347]u8{}.len, [(int(usize(isize_b)) & 1023) + 1]u8{}.len, stored347, [stored347]u8{}.len) // #347
	c.compare('usize(isize_b)', size347, value_347()) // #347
	c.compare('stored usize(isize_b)', stored347, from_copy_347()) // #347
	c.check('usize(char_a)', size348, [size348]u8{}.len, [(int(usize(char_a)) & 1023) + 1]u8{}.len, stored348, [stored348]u8{}.len) // #348
	c.compare('usize(char_a)', size348, value_348()) // #348
	c.compare('stored usize(char_a)', stored348, from_copy_348()) // #348
	c.check('usize(char_b)', size349, [size349]u8{}.len, [(int(usize(char_b)) & 1023) + 1]u8{}.len, stored349, [stored349]u8{}.len) // #349
	c.compare('usize(char_b)', size349, value_349()) // #349
	c.compare('stored usize(char_b)', stored349, from_copy_349()) // #349
	c.check('usize(size_a)', size350, [size350]u8{}.len, [(int(usize(size_a)) & 1023) + 1]u8{}.len, stored350, [stored350]u8{}.len) // #350
	c.compare('usize(size_a)', size350, value_350()) // #350
	c.compare('stored usize(size_a)', stored350, from_copy_350()) // #350
	c.check('usize(size_b)', size351, [size351]u8{}.len, [(int(usize(size_b)) & 1023) + 1]u8{}.len, stored351, [stored351]u8{}.len) // #351
	c.compare('usize(size_b)', size351, value_351()) // #351
	c.compare('stored usize(size_b)', stored351, from_copy_351()) // #351
	c.check('isize(i8_a)', size352, [size352]u8{}.len, [(int(isize(i8_a)) & 1023) + 1]u8{}.len, stored352, [stored352]u8{}.len) // #352
	c.compare('isize(i8_a)', size352, value_352()) // #352
	c.compare('stored isize(i8_a)', stored352, from_copy_352()) // #352
	c.check('isize(i8_b)', size353, [size353]u8{}.len, [(int(isize(i8_b)) & 1023) + 1]u8{}.len, stored353, [stored353]u8{}.len) // #353
	c.compare('isize(i8_b)', size353, value_353()) // #353
	c.compare('stored isize(i8_b)', stored353, from_copy_353()) // #353
	c.check('isize(u8_a)', size354, [size354]u8{}.len, [(int(isize(u8_a)) & 1023) + 1]u8{}.len, stored354, [stored354]u8{}.len) // #354
	c.compare('isize(u8_a)', size354, value_354()) // #354
	c.compare('stored isize(u8_a)', stored354, from_copy_354()) // #354
	c.check('isize(u8_b)', size355, [size355]u8{}.len, [(int(isize(u8_b)) & 1023) + 1]u8{}.len, stored355, [stored355]u8{}.len) // #355
	c.compare('isize(u8_b)', size355, value_355()) // #355
	c.compare('stored isize(u8_b)', stored355, from_copy_355()) // #355
	c.check('isize(i16_a)', size356, [size356]u8{}.len, [(int(isize(i16_a)) & 1023) + 1]u8{}.len, stored356, [stored356]u8{}.len) // #356
	c.compare('isize(i16_a)', size356, value_356()) // #356
	c.compare('stored isize(i16_a)', stored356, from_copy_356()) // #356
	c.check('isize(i16_b)', size357, [size357]u8{}.len, [(int(isize(i16_b)) & 1023) + 1]u8{}.len, stored357, [stored357]u8{}.len) // #357
	c.compare('isize(i16_b)', size357, value_357()) // #357
	c.compare('stored isize(i16_b)', stored357, from_copy_357()) // #357
	c.check('isize(u16_a)', size358, [size358]u8{}.len, [(int(isize(u16_a)) & 1023) + 1]u8{}.len, stored358, [stored358]u8{}.len) // #358
	c.compare('isize(u16_a)', size358, value_358()) // #358
	c.compare('stored isize(u16_a)', stored358, from_copy_358()) // #358
	c.check('isize(u16_b)', size359, [size359]u8{}.len, [(int(isize(u16_b)) & 1023) + 1]u8{}.len, stored359, [stored359]u8{}.len) // #359
	c.compare('isize(u16_b)', size359, value_359()) // #359
	c.compare('stored isize(u16_b)', stored359, from_copy_359()) // #359
}

fn part12(mut c Counter) {
	c.check('isize(i32_a)', size360, [size360]u8{}.len, [(int(isize(i32_a)) & 1023) + 1]u8{}.len, stored360, [stored360]u8{}.len) // #360
	c.compare('isize(i32_a)', size360, value_360()) // #360
	c.compare('stored isize(i32_a)', stored360, from_copy_360()) // #360
	c.check('isize(i32_b)', size361, [size361]u8{}.len, [(int(isize(i32_b)) & 1023) + 1]u8{}.len, stored361, [stored361]u8{}.len) // #361
	c.compare('isize(i32_b)', size361, value_361()) // #361
	c.compare('stored isize(i32_b)', stored361, from_copy_361()) // #361
	c.check('isize(u32_a)', size362, [size362]u8{}.len, [(int(isize(u32_a)) & 1023) + 1]u8{}.len, stored362, [stored362]u8{}.len) // #362
	c.compare('isize(u32_a)', size362, value_362()) // #362
	c.compare('stored isize(u32_a)', stored362, from_copy_362()) // #362
	c.check('isize(u32_b)', size363, [size363]u8{}.len, [(int(isize(u32_b)) & 1023) + 1]u8{}.len, stored363, [stored363]u8{}.len) // #363
	c.compare('isize(u32_b)', size363, value_363()) // #363
	c.compare('stored isize(u32_b)', stored363, from_copy_363()) // #363
	c.check('isize(i64_a)', size364, [size364]u8{}.len, [(int(isize(i64_a)) & 1023) + 1]u8{}.len, stored364, [stored364]u8{}.len) // #364
	c.compare('isize(i64_a)', size364, value_364()) // #364
	c.compare('stored isize(i64_a)', stored364, from_copy_364()) // #364
	c.check('isize(i64_b)', size365, [size365]u8{}.len, [(int(isize(i64_b)) & 1023) + 1]u8{}.len, stored365, [stored365]u8{}.len) // #365
	c.compare('isize(i64_b)', size365, value_365()) // #365
	c.compare('stored isize(i64_b)', stored365, from_copy_365()) // #365
	c.check('isize(u64_a)', size366, [size366]u8{}.len, [(int(isize(u64_a)) & 1023) + 1]u8{}.len, stored366, [stored366]u8{}.len) // #366
	c.compare('isize(u64_a)', size366, value_366()) // #366
	c.compare('stored isize(u64_a)', stored366, from_copy_366()) // #366
	c.check('isize(u64_b)', size367, [size367]u8{}.len, [(int(isize(u64_b)) & 1023) + 1]u8{}.len, stored367, [stored367]u8{}.len) // #367
	c.compare('isize(u64_b)', size367, value_367()) // #367
	c.compare('stored isize(u64_b)', stored367, from_copy_367()) // #367
	c.check('isize(int_a)', size368, [size368]u8{}.len, [(int(isize(int_a)) & 1023) + 1]u8{}.len, stored368, [stored368]u8{}.len) // #368
	c.compare('isize(int_a)', size368, value_368()) // #368
	c.compare('stored isize(int_a)', stored368, from_copy_368()) // #368
	c.check('isize(int_b)', size369, [size369]u8{}.len, [(int(isize(int_b)) & 1023) + 1]u8{}.len, stored369, [stored369]u8{}.len) // #369
	c.compare('isize(int_b)', size369, value_369()) // #369
	c.compare('stored isize(int_b)', stored369, from_copy_369()) // #369
	c.check('isize(lit_a)', size370, [size370]u8{}.len, [(int(isize(lit_a)) & 1023) + 1]u8{}.len, stored370, [stored370]u8{}.len) // #370
	c.compare('isize(lit_a)', size370, value_370()) // #370
	c.compare('stored isize(lit_a)', stored370, from_copy_370()) // #370
	c.check('isize(lit_b)', size371, [size371]u8{}.len, [(int(isize(lit_b)) & 1023) + 1]u8{}.len, stored371, [stored371]u8{}.len) // #371
	c.compare('isize(lit_b)', size371, value_371()) // #371
	c.compare('stored isize(lit_b)', stored371, from_copy_371()) // #371
	c.check('isize(sum_a)', size372, [size372]u8{}.len, [(int(isize(sum_a)) & 1023) + 1]u8{}.len, stored372, [stored372]u8{}.len) // #372
	c.compare('isize(sum_a)', size372, value_372()) // #372
	c.compare('stored isize(sum_a)', stored372, from_copy_372()) // #372
	c.check('isize(sum_b)', size373, [size373]u8{}.len, [(int(isize(sum_b)) & 1023) + 1]u8{}.len, stored373, [stored373]u8{}.len) // #373
	c.compare('isize(sum_b)', size373, value_373()) // #373
	c.compare('stored isize(sum_b)', stored373, from_copy_373()) // #373
	c.check('isize(rune_a)', size374, [size374]u8{}.len, [(int(isize(rune_a)) & 1023) + 1]u8{}.len, stored374, [stored374]u8{}.len) // #374
	c.compare('isize(rune_a)', size374, value_374()) // #374
	c.compare('stored isize(rune_a)', stored374, from_copy_374()) // #374
	c.check('isize(rune_b)', size375, [size375]u8{}.len, [(int(isize(rune_b)) & 1023) + 1]u8{}.len, stored375, [stored375]u8{}.len) // #375
	c.compare('isize(rune_b)', size375, value_375()) // #375
	c.compare('stored isize(rune_b)', stored375, from_copy_375()) // #375
	c.check('isize(usize_a)', size376, [size376]u8{}.len, [(int(isize(usize_a)) & 1023) + 1]u8{}.len, stored376, [stored376]u8{}.len) // #376
	c.compare('isize(usize_a)', size376, value_376()) // #376
	c.compare('stored isize(usize_a)', stored376, from_copy_376()) // #376
	c.check('isize(usize_b)', size377, [size377]u8{}.len, [(int(isize(usize_b)) & 1023) + 1]u8{}.len, stored377, [stored377]u8{}.len) // #377
	c.compare('isize(usize_b)', size377, value_377()) // #377
	c.compare('stored isize(usize_b)', stored377, from_copy_377()) // #377
	c.check('isize(isize_a)', size378, [size378]u8{}.len, [(int(isize(isize_a)) & 1023) + 1]u8{}.len, stored378, [stored378]u8{}.len) // #378
	c.compare('isize(isize_a)', size378, value_378()) // #378
	c.compare('stored isize(isize_a)', stored378, from_copy_378()) // #378
	c.check('isize(isize_b)', size379, [size379]u8{}.len, [(int(isize(isize_b)) & 1023) + 1]u8{}.len, stored379, [stored379]u8{}.len) // #379
	c.compare('isize(isize_b)', size379, value_379()) // #379
	c.compare('stored isize(isize_b)', stored379, from_copy_379()) // #379
	c.check('isize(char_a)', size380, [size380]u8{}.len, [(int(isize(char_a)) & 1023) + 1]u8{}.len, stored380, [stored380]u8{}.len) // #380
	c.compare('isize(char_a)', size380, value_380()) // #380
	c.compare('stored isize(char_a)', stored380, from_copy_380()) // #380
	c.check('isize(char_b)', size381, [size381]u8{}.len, [(int(isize(char_b)) & 1023) + 1]u8{}.len, stored381, [stored381]u8{}.len) // #381
	c.compare('isize(char_b)', size381, value_381()) // #381
	c.compare('stored isize(char_b)', stored381, from_copy_381()) // #381
	c.check('isize(size_a)', size382, [size382]u8{}.len, [(int(isize(size_a)) & 1023) + 1]u8{}.len, stored382, [stored382]u8{}.len) // #382
	c.compare('isize(size_a)', size382, value_382()) // #382
	c.compare('stored isize(size_a)', stored382, from_copy_382()) // #382
	c.check('isize(size_b)', size383, [size383]u8{}.len, [(int(isize(size_b)) & 1023) + 1]u8{}.len, stored383, [stored383]u8{}.len) // #383
	c.compare('isize(size_b)', size383, value_383()) // #383
	c.compare('stored isize(size_b)', stored383, from_copy_383()) // #383
}

fn main() {
	mut c := Counter{}
	part0(mut c)
	part1(mut c)
	part2(mut c)
	part3(mut c)
	part4(mut c)
	part5(mut c)
	part6(mut c)
	part7(mut c)
	part8(mut c)
	part9(mut c)
	part10(mut c)
	part11(mut c)
	part12(mut c)
	println('different lengths: ${c.lengths}')
	eprintln('different functions: ${c.functions}')
}
