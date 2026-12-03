package com.emberlights.offthecharts.dto;

import lombok.Builder;

@Builder
public record StatsDto(long albums, long songs, long genres, long playlists) {}
