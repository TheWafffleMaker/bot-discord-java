package fr.ritonquilol.discord.shepard.util;

import java.time.Duration;

public class FormatUtils {

    private FormatUtils() {}

    public static String formatDuration(long duration) {

        Duration formattedDuration = Duration.ofMillis(duration);
        long hours = formattedDuration.toHours();
        long minutes = formattedDuration.toMinutesPart();
        long seconds = formattedDuration.toSecondsPart();
        return hours > 0
                ? String.format("%d:%02d:%02d", hours, minutes, seconds)
                : String.format("%02d:%02d", minutes, seconds);
    }
}
