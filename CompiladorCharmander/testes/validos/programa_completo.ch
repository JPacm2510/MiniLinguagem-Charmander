char: temperatura = 2;
char: limite = 5;

charmander: mostrarTemperatura() {
    charmander!(temperatura);
}

char char(temperatura < limite) {
    mostrarTemperatura();
    temperatura = temperatura + 1;
}

char?(temperatura == limite) {
    charmander!(temperatura);
} charmander? {
    charmander!(0);
}
