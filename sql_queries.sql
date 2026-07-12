create database ipl;
use ipl;

CREATE TABLE IPL_Player_Stats (
    Player_Name VARCHAR(100),
    Year INT,
    Matches_Batted INT,
    Not_Outs INT,
    Runs_Scored INT,
    Highest_Score VARCHAR(20),
    Batting_Average DECIMAL(10,2),
    Balls_Faced INT,
    Batting_Strike_Rate DECIMAL(10,2),
    Centuries INT,
    Half_Centuries INT,
    Fours INT,
    Sixes INT,
    Catches_Taken INT,
    Stumpings INT,
    Matches_Bowled INT,
    Balls_Bowled INT,
    Runs_Conceded INT,
    Wickets_Taken INT,
    Best_Bowling_Match VARCHAR(20),
    Bowling_Average DECIMAL(10,2),
    Economy_Rate DECIMAL(10,2),
    Bowling_Strike_Rate DECIMAL(10,2),
    Four_Wicket_Hauls INT,
    Five_Wicket_Hauls INT
);

select * from ipl_player_stats;

#  Find the maximum runs scored in a single season.
Select Player_Name,Year, Runs_Scored
from ipl_player_stats
order by Runs_Scored desc
limit 1;

# Find the minimum economy rate.
select Player_Name, year,Economy_Rate
from ipl_player_stats
order by Economy_Rate;

# Show unique player names.
select distinct Player_Name
from ipl_player_stats;

# Inntermediate Level
# Find top 10 run_Scorer.
select Player_Name,Runs_Scored
from ipl_player_stats
order by Runs_Scored desc
limit 10;
select * from ipl_player_stats;

# Find the top 10 wicket takers.
select Player_Name, Wickets_Taken
from ipl_player_stats
order by Wickets_Taken desc;

# Find players who scored at least one century.
select * from ipl_player_stats;

Select Player_Name , sum(Centuries) as total_centuries
from ipl_player_stats 
group by Player_Name
having sum(Centuries) >=1 
order by total_centuries desc;

# Find players with more than 5 half-centuries.
select Player_Name,sum(Centuries) as total_centuries
from ipl_Player_stats
group by Player_Name
having sum(Centuries) >=5
order by total_centuries desc;

# Find the player with the highest strike rate.
select Player_Name , max(Batting_Strike_Rate) as Highest_strike_rate
from ipl_player_stats
group by Player_Name
order by Highest_strike_rate desc
limit 1;

# Count how many players played in each year.
select count(Player_Name) as no_of_player, year
from ipl_player_stats
group by year;

# Find the total number of centuries scored every year.
select sum(Centuries) as Centuries_scored, year
from ipl_player_stats
group by Year
order by Centuries_scored desc;

# Advance Level

# Rank players by total runs
select * from ipl_player_stats;
Select Player_Name , sum(Runs_Scored) as total_runs,
Rank () over(order by sum(Runs_Scored) desc)
from ipl_player_stats
group by Player_Name;

# Rank players using DENSE_RANK().
select * from ipl_player_stats;
Select Player_Name , sum(Runs_Scored) as total_runs,
dense_rank () over(order by sum(Runs_Scored) desc)
from ipl_player_stats
group by Player_Name;

# Find the second-highest run scorer.
select Player_Name,sum(Runs_Scored)
from ipl_player_stats
group by Player_Name
order by sum(Runs_Scored) desc
limit 1  offset 1;

# Find the third-highest wicket taker.
select * from ipl_player_stats;
select Player_Name , sum(Wickets_Taken) as total_wickets
from ipl_player_stats
group by Player_Name
order by total_wickets desc
limit 1 offset 2;

# Find the year in which the highest total runs were scored.
Select sum(Runs_Scored) as highest_total_runs , year
from ipl_player_stats
group by year
order by highest_total_runs desc
limit 1;

# Portfolio-Level Business Questions
# Who was the most consistent batsman from 2008–2025?
select Player_Name, sum(Runs_Scored) as Total_runs
from ipl_player_stats
where year between 2008 and 2025
group by Player_Name
order by Total_runs desc
limit 1;


select * from ipl_player_stats;













