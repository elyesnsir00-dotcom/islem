/*
 * Modele volontairement incorrect :
 * l'emetteur ajoute 1 a chaque message.
 * Le recepteur doit detecter l'erreur avec assert().
 */
#define NB_MESSAGES 3

chan canal = [2] of { byte };
byte recus = 0;

active proctype Emetteur()
{
    byte message = 1;

    do
    :: message <= NB_MESSAGES ->
        canal!(message + 1); /* ERREUR volontaire */
        printf("[A] Message %d envoye (valeur modifiee)\n", message + 1);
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
        printf("[B] Message %d recu, message %d attendu\n",
               message, attendu);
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
