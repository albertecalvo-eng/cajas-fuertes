// script.js
document.addEventListener('DOMContentLoaded', () => {
    const correctCombination = '427358'; // Cambia esto a la combinación que quieras
    const unlockButton = document.getElementById('unlockButton');
    const safeDoor = document.getElementById('safeDoor');

    unlockButton.addEventListener('click', () => {
        const enteredCombination = 
            document.getElementById('digit1').value +
            document.getElementById('digit2').value +
            document.getElementById('digit3').value +
            document.getElementById('digit4').value +
            document.getElementById('digit5').value +
            document.getElementById('digit6').value;

        if (enteredCombination === correctCombination) {
            safeDoor.classList.add('open');
        }
        // Si es incorrecto, no pasa nada, como especificado
    });
});