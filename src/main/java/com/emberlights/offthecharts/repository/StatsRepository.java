package com.emberlights.offthecharts.repository;

import com.emberlights.offthecharts.dto.StatsDto;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class StatsRepository {

  private final JdbcTemplate jdbc;

  public StatsRepository(JdbcTemplate jdbc) {
    this.jdbc = jdbc;
  }

  public StatsDto getTotalStats() {
    String sql =
        """
        SELECT
        (SELECT COUNT(*) FROM Albums)       AS albums,
        (SELECT COUNT(*) FROM Songs)        AS songs,
        (SELECT COUNT(*) FROM Genres)       AS genres,
        (SELECT COUNT(*) FROM Playlists)    AS playlists
        """;

    return jdbc.queryForObject(
        sql,
        (rs, rowNum) -> new StatsDto(
            rs.getLong("albums"),
            rs.getLong("songs"),
            rs.getLong("genres"),
            rs.getLong("playlists")));
  }
}
