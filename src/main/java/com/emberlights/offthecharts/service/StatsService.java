package com.emberlights.offthecharts.service;

import com.emberlights.offthecharts.dto.StatsDto;
import com.emberlights.offthecharts.repository.StatsRepository;
import org.springframework.stereotype.Service;

@Service
public class StatsService {

  private final StatsRepository statsRepository;

  public StatsService(StatsRepository statsRepository) {
    this.statsRepository = statsRepository;
  }

  public StatsDto getStats() {
    return statsRepository.getTotalStats();
  }
}
