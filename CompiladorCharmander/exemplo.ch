char: fogo = 0;
char: limite = 3;

charmander: mostrarFogo() {
    charmander!(fogo);
}

char char(fogo < limite) {
    mostrarFogo();
    fogo = fogo + 1;
}

char?(fogo == limite) {
    charmander!(fogo);
} charmander? {
    charmander!(0);
}
