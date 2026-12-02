# Off The Charts - API Routes
## Implemented
### GET Methods
#### Songs Entity
- All Songs
- Song by songID
- Search for a Song by id, name, genreID, or songDuration
- Get Songs by Playlist ID

- Random Song by Genre
- Multiple Random Songs by Genre

#### Genres Entity
- Get all Genres 
- Get Genre by ID 
- Search Genre by Name

#### Playlists Entity
- Get All Playlists
- Get Playlist By ID
- Search for Playlists

### POST Methods
#### Playlists Entity
- Create Playlist

#### Songs Entity
- Create Song

#### Genres Entity
- Create Genre

### PUT Methods
#### Playlists Entity
- Update a Playlist
- Rerandomize a Playlist Song

#### Songs Entity
- Put Song

#### Genres Entity
- Update Genre

### DELETE Methods
#### Genres Entity
- Delete Genre by ID 

## Planned
### Playlist Songs
#### Delete Methods
- Delete song in playlist

#### Post Methods
- Create song in playlist
(These can be used to ensure songcount for playlist matches the number of containing songs)
