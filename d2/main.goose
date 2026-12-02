import os;
import dictionary;
import std;

struct OrderedItem {
    id: u64,
    freq: u32
}

const tape = "roygbv";

fn tape2idx(c: u8) -> i64 {
    match c {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        _ => -1
    }
}

fn part1(instructions: u8[:]) {
    var cur_idx = 0;
    var step_cnt = 0;
    for c in instructions {
        let new_idx = tape2idx(c);
        guard new_idx >= 0 else { continue; }

        step_cnt += (new_idx - cur_idx - 1) % tape.len + 1;
        cur_idx = new_idx;
    }

    print("steps: ", step_cnt);
}

fn part2(instructions: u8[:]) {
    let cnts = dictionary<u8, u64> {};
    for c in instructions {
        cnts.update(c, 0) { it += 1; }
    }

    var total = 0;
    var cur_idx = 0;
    // The furthest index is always the previous one (starting at r)
    let iter_tape = "rvbgyo";
    for t in iter_tape {
        let cnt = cnts.get(t);
        guard cnt else { continue; }
        let new_idx = tape2idx(t);
        guard new_idx >= 0 else { continue; }

        // cost to go to next idx
        total += (new_idx - cur_idx - 1) % tape.len + 1;
        // use all the remaining items because self is always the furthest
        total += ((cnt - 1) * 6) as i64;
        cur_idx = new_idx;
    }

    print("optimal steps: ", total);
}

fn main() {
    let instructions: u8[>..] = [];
    read_file("./input", instructions);

    part1(instructions);
    part2(instructions);
}
