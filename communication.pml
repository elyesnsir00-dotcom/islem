/*
 * Projet SPIN : communication entre deux processus
 * Modele correct : A envoie trois messages, B les recoit dans l'ordre.
 */
#define NB_MESSAGES 3

chan canal = [2] of { byte };
byte recus = 0;

active proctype Emetteur()
{
    byte message = 1;

    do
    :: message <= NB_MESSAGES ->
        canal!message;
        printf("[A] Message %d envoye\n", message);
        message++
    :: else -> break
    od;

    printf("[A] Transmission terminee\n");
}

active proctype Recepteur()
{
    byte message;
    byte attendu = 1;

    do
    :: canal?message ->
        printf("[B] Message %d recu\n", message);
        assert(message == attendu);

        attendu++;
        recus++;

        if
        :: recus == NB_MESSAGES -> break
        :: else -> skip
        fi
    od;

    assert(recus == NB_MESSAGES);
    printf("[B] Tous les messages ont ete recus\n");
}
