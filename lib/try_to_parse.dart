bool tryToParse(String option) => (int.tryParse(option.trim()) != null);
/* Si del parseo resulta un número, cumple con la condición de ser distinto de null y retorna true
 Si del parseo resulta un null, no cumple con la condición al ser igual a null y returna false */
