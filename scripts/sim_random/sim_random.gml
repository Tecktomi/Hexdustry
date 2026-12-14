function sim_random(n, seed = 1){
    sim_seed[seed] = (int64(sim_seed[seed]) * 1103515245 + 12345) & 0x7FFFFFFF
    return (sim_seed[seed] / 0x7FFFFFFF) * n
}