# Write your MySQL query statement below

# find the total rxn cnt
With cte_cnt As(
    Select user_id,
           count(*) as total_rxn_cnt
    From reactions
    Group by user_id
    Having Count(distinct content_id) >= 5
),

# filter to users with at least 5 distinct content engagement and get reaction count
cte_rxn As(
    Select user_id, 
           reaction,
           count(*) as rxn_cnt
    From reactions 
    Where user_id in (Select user_id From cte_cnt)
    Group by user_id, reaction
),

# get top reaction for filtered users
cte_top_rxn As(
    Select user_id, 
           reaction as dominant_reaction,
           rxn_cnt as top_rxn_cnt
    From (Select *,
                 Row_Number() Over(Partition By user_id Order by rxn_cnt DESC) As 'rnk'  
           From cte_rxn) sub
    Where rnk = 1

)

# compute reaction ratio and select those with a ratio >= 06
Select user_id,
       dominant_reaction,
       Round(ratio, 2) AS reaction_ratio
From (Select a.user_id,
             dominant_reaction,
             top_rxn_cnt/total_rxn_cnt as ratio 
      From cte_cnt a
      Join cte_top_rxn b
      on a.user_id = b.user_id) sub
where ratio >= 0.6
Order by reaction_ratio DESC, user_id ASC

