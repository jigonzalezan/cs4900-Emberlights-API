package com.emberlights.offthecharts.dto;

import java.util.Date;
import lombok.Builder;
import lombok.Data;
import lombok.Value;

@Builder
@Data
@Value
public class AlbumDto {
  Integer albumID;
  String albumName;
  String artistName;
  Date creationDate;
}
