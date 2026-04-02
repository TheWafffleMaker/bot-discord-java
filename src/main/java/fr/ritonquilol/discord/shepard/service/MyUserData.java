package fr.ritonquilol.discord.shepard.service;

public record MyUserData(long requester, String fileName) {

    public MyUserData(long requester) {
        this(requester, null);
    }

    /**
     * Retourne le nom du fichier si présent, sinon le titre de la track fourni par Lavalink.
     */
    public String getDisplayTitle(String lavalinkTitle) {
        if (fileName != null && !fileName.isBlank()) {
            return fileName;
        }
        return lavalinkTitle;
    }
}