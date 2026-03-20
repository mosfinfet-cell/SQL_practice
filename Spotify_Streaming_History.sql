/*
Question link: https://datalemur.com/questions/spotify-streaming-history 
  
*/

--  Two solutions are given below - one using UNION ALL and the other using CTE and joins


SELECT
  user_id,
  song_id, 
  sum(song_plays) as song_plays
FROM (
    -- History table 
    select 
      user_id, 
      song_id,
      song_plays
    from songs_history
     
    UNION ALL
    
    -- weekly table
    SELECT  
      user_id,
      song_id, 
      count(*) as song_plays
    FROM  songs_weekly
    where listen_time < '2022-08-05 00:00:00'
    group by user_id, song_id 
) master_table

group by user_id, song_id
order by song_plays desc


/*
With current_week_song_play_count as (
  SELECT 
    user_id,
    song_id,
    count(song_id) as curr_week_song_plays
  FROM songs_weekly
  where listen_time < '2022-08-05 00:00:00'
  group by user_id, song_id
)
SELECT  
  COALESCE(CWSP.user_id, SH.user_id) as user_id,
  COALESCE(CWSP.song_id, SH.song_id) as song_id,
  (COALESCE(CWSP.curr_week_song_plays,0) + COALESCE(SH.song_plays, 0) ) as song_plays
FROM
  current_week_song_play_count CWSP
  full OUTER join  songs_history SH 
  on CWSP.user_id = SH.user_id AND CWSP.song_id = SH.song_id
  
order by song_plays DESC

*/
  
