ALTER TABLE albums
ADD CONSTRAINT PK_albums PRIMARY KEY (id);

ALTER TABLE artists
ADD CONSTRAINT PK_artists PRIMARY KEY (id);

ALTER TABLE audio_features
ADD CONSTRAINT PK_audio_features PRIMARY KEY (id);

ALTER TABLE genres
ADD CONSTRAINT PK_genres PRIMARY KEY (name);

ALTER TABLE tracks
ADD CONSTRAINT PK_tracks PRIMARY KEY (id);


ALTER TABLE r_albums_artists
ADD CONSTRAINT FK_r_albums_artists_album
FOREIGN KEY (album_id) REFERENCES albums(id);

ALTER TABLE r_albums_artists
ADD CONSTRAINT FK_r_albums_artists_artist
FOREIGN KEY (artist_id) REFERENCES artists(id);

ALTER TABLE r_albums_tracks
ADD CONSTRAINT FK_r_albums_tracks_album
FOREIGN KEY (album_id) REFERENCES albums(id);

ALTER TABLE r_albums_tracks
ADD CONSTRAINT FK_r_albums_tracks_track
FOREIGN KEY (track_id) REFERENCES tracks(id);

ALTER TABLE r_artist_genre
ADD CONSTRAINT FK_r_artist_genre_artist
FOREIGN KEY (artist_id) REFERENCES artists(id);

ALTER TABLE r_artist_genre
ADD CONSTRAINT FK_r_artist_genre_genre
FOREIGN KEY (genre_name) REFERENCES genres(name);

ALTER TABLE r_track_artist
ADD CONSTRAINT FK_r_tracl_artist_track
FOREIGN KEY (track_id) REFERENCES tracks(id);

ALTER TABLE r_track_artist
ADD CONSTRAINT FK_r_tracl_artist_artist
FOREIGN KEY (artist_id) REFERENCES artists(id);

ALTER TABLE audio_features
ADD CONSTRAINT FK_audio_features

FOREIGN KEY (id) REFERENCES tracks(id);



