package com.emberlights.offthecharts.service;

import com.emberlights.offthecharts.dto.PlaylistsDto;
import com.emberlights.offthecharts.dto.PlaylistsRequestDto;
import com.emberlights.offthecharts.mapper.PlaylistsDtoMapper;
import com.emberlights.offthecharts.mapper.PlaylistsRequestDtoMapper;
import com.emberlights.offthecharts.model.Playlists;
import com.emberlights.offthecharts.repository.PlaylistsRepository;
import jakarta.persistence.EntityNotFoundException;
import java.util.List;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@RequiredArgsConstructor
@Service
public class PlaylistsService {
  private final PlaylistsRepository playlistsRepository;
  private final PlaylistsDtoMapper playlistsDtoMapper;
  private final PlaylistsRequestDtoMapper playlistsRequestDtoMapper;

  public List<Playlists> getAllPlaylists() {
    return playlistsRepository.findAll();
  }

  public Playlists getPlaylistsById(Integer id) throws EntityNotFoundException {
    return playlistsRepository
        .findById(id)
        .orElseThrow(() -> new EntityNotFoundException("Playlist (" + id + ") not found"));
  }

  public List<Playlists> getPlaylistBySearch(String playlistName) {
    return playlistsRepository.findByPlaylistNameContaining(playlistName);
  }

  public Playlists createPlaylists(PlaylistsRequestDto playlistsDto) throws EntityNotFoundException {
    return playlistsRepository.saveAndFlush(playlistsRequestDtoMapper.toEntity(playlistsDto));
  }

  public PlaylistsDto putPlaylists(Integer id, PlaylistsRequestDto playlistsRequestDto) {
    Playlists playlists = playlistsRepository
        .findById(id)
        .orElseThrow(() -> new EntityNotFoundException("Playlist (" + ") not found"));
    Playlists updatePlaylists = playlistsRepository.saveAndFlush(
        playlistsRequestDtoMapper.updateEntity(playlistsRequestDto, playlists));

    return playlistsDtoMapper.toDto(updatePlaylists);
  }
}
