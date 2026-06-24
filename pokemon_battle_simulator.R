#cleaning up data for game preference

pokemon <- read.csv("https://uofi.box.com/shared/static/bt3tcnfay7i4slaub101atnpuxdr1dp1")

gen1_pokemon <- subset(pokemon, Generation == 1) #narrowing down to around 166 pokemon options

gen1_pokemon$Evolution <- c("Basic","1","2(Done)","Mega","Basic","1","2(Done)","Mega","Mega","Basic","1","2(Done)","Mega","Basic","1","2(Done)","Basic","1","2(Done)","Mega","Basic","1","2(Done)","Mega","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1","2(Done)","Basic","1","2(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1","2(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1","2(Done)","Basic","1","2(Done)","Mega",
                            "Basic","1","2(Done)","Basic","1","2(Done)","Basic","1(Done)","Basic","1","2(Done)","Basic","1(Done)","Basic","1(Done)","Mega","Basic","1(Done)","Basic(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1","2(Done)","Mega","Basic(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic(Done)","Basic(Done)","Basic(Done)","Basic","1(Done)","Basic","1(Done)","Basic(Done)","Basic(Done)","Basic(Done)","Mega","Basic","1(Done)","Basic","1(Done)","Basic","1(Done)","Basic(Done)","Basic(Done)","Basic(Done)","Basic(Done)","Basic(Done)","Basic(Done)","Mega",
                            "Basic(Done)","Basic","1(Done)","Mega","Basic(Done)","Basic(Done)","Basic","1","1(Done)","1(Done)","Basic(Done)","Basic","1(Done)","Basic","1(Done)","Basic(Done)","Mega","Basic(Done)","Basic(Done)","Basic(Done)","Basic(Done)","Basic","1","2(Done)","Basic(Done)","Mega","Mega","Basic(Done)")
gen1_pokemon[4,"Name"] <- "Mega Venasaur"
gen1_pokemon[8,"Name"] <- "Mega Charizard X"
gen1_pokemon[9,"Name"] <- "Mega Charizard Y"
gen1_pokemon[13,"Name"] <- "Mega Blastoise"
gen1_pokemon[20,"Name"] <- "Mega Beedrill"
gen1_pokemon[24,"Name"] <- "Mega Pidgeot"
gen1_pokemon[72,"Name"] <- "Mega Alakazam"
gen1_pokemon[88,"Name"] <- "Mega Slowbro"
gen1_pokemon[103,"Name"] <- "Mega Gengar"
gen1_pokemon[125,"Name"] <- "Mega Kangaskhan"
gen1_pokemon[138,"Name"] <- "Mega Pinsir"
gen1_pokemon[142,"Name"] <- "Mega Gyrados"
gen1_pokemon[155,"Name"] <- "Mega Aerodactyl"
gen1_pokemon[164,"Name"] <- "Mega Mewtwo X"
gen1_pokemon[165,"Name"] <- "Mega Mewtwo Y" #you will not be allowed to play as these pokemon, they're for hard mode opponents 

#creating strengths and weaknesses based on the pokemon games

type_chart <- list(
  Fire = list(strong = c("Grass","Bug","Ice"), weak = c("Fire","Water","Rock","Dragon"), no_effect = c()),
  Water = list(strong = c("Fire","Ground","Rock"), weak = c("Water","Grass","Dragon"), no_effect = c()),
  Grass = list(strong = c("Water","Ground","Rock"), weak = c("Fire","Grass","Poison","Flying","Bug","Dragon"), no_effect = c()),
  Poison = list(strong = c("Grass","Bug","Fairy"), weak = c("Poison","Ground","Rock","Ghost"), no_effect = c()),
  Flying = list(strong = c("Grass","Fighting","Bug"), weak = c("Electric","Rock"), no_effect = c()),
  Dragon = list(strong = c("Dragon"), weak = c(), no_effect = c("Fairy")),
  Bug = list(strong = c("Grass","Psychic"), weak = c("Fire","Flying","Fighting","Ghost","Poison"), no_effect = c()),
  Normal = list(strong = c(), weak = c("Rock"), no_effect = c("Ghost")),
  Electric = list(strong = c("Water","Flying"), weak = c("Electric","Grass","Dragon"), no_effect = c("Ground")),
  Ground = list(strong = c("Fire","Electric","Poison","Rock"), weak = c("Grass","Bug"), no_effect = c("Flying")),
  Fairy = list(strong = c("Fighting","Dragon"), weak = c("Fire","Poison"), no_effect = c()),
  Fighting = list(strong = c("Normal","Ice","Rock"), weak = c("Poison","Flying","Psychic","Bug","Fairy"), no_effect = c("Ghost")),
  Rock = list(strong = c("Fire","Ice","Flying","Bug"), weak = c("Fighting","Ground"), no_effect = c()),
  Psychic = list(strong = c("Fighting","Poison"), weak = c("Psychic"), no_effect = c()),
  Ice = list(strong = c("Grass","Ground","Flying","Dragon"), weak = c("Fire","Water","Ice"), no_effect = c()),
  Ghost = list(strong = c("Ghost"), weak = c(), no_effect = c("Normal","Psychic"))
)
View(gen1_pokemon)
View(type_chart)


#Game introduction

name <- readline(prompt = "Welcome to Pokémon Fight Club! Please enter your name to begin: ")
cat(paste0("\nWelcome, Trainer ", name, "!\n"))
cat("\nYou've managed your way into the underground of the Pokémon World - hidden deep beneath Pallet Town.\n")
cat("Down here, we don't battle for sport, but for survival. Strategy, strength, and resilience are all that matter here.\n")
cat("\nYou'll assemble a team of three fighters from the Kanto Region (Generation 1).\n")
cat("Your mission: keep your Pokémon alive by any means necessary in turn-based combat.\n")
cat("Choose wisely, battle fiercely, and maybe... you'll make it out a champion.\n")


#Difficulty selection

cat("\nChoose your difficulty level:\n")
cat("1. Easy   - Face unevolved Pokémon with lower stats.\n")
cat("2. Normal - Face balanced opponents with moderate power.\n")
cat("3. Hard   - Face top-tier Pokémon bred to be killing machines...\n")
cat(paste0("\n----------------------------------------------------------------------------\n"))

difficulty <- ""
while (!(difficulty %in% c("1", "2", "3"))) { #will only allow 1,2,3 to be inputted
  difficulty <- readline(prompt = "Enter the number to your desired difficulty (1/2/3) ('q' to quit): ")
  
  #Quit check
  if (tolower(difficulty) %in% c("q","quit")){
    stop("GAME ENDED BY USER.")
  }else if (!(difficulty %in% c("1", "2", "3"))) {
    cat("Invalid input. Please choose 1, 2, or 3.\n")
  }
}

difficulty_level <- switch(difficulty, "1" = "easy", "2" = "normal", "3" = "hard")
cat(paste0("\nYou selected ", difficulty_level, " mode. Get ready", if(difficulty_level == "hard") " and good luck..", "."))


#User's Pokemon Selection 

cat("\nIt's time to submit your team to the fight card.(You cannot use Mega Pokémon)\n")
user_team <- character(3)

for (i in 1:3){
  repeat{
    choice <- readline(prompt = paste0("\nEnter the name of Pokémon #", i, " ('q' to quit): "))
   
    #Quit check
     if (tolower(choice) %in% c("q","quit")){
      stop("GAME ENDED BY USER.")
    }
    
    choice <- toupper(trimws(choice)) 
    
    if (!(choice %in% toupper(gen1_pokemon$Name))){ #trimws will intentionally leave out Mega Evolutions when checking if in gen1
      cat("That Pokémon is not in the Generation 1 list. Please try again.\n")
      
    } else if (choice %in% user_team){
      cat("You've already selected that Pokémon. Choose a different one.\n")
      
    } else {
      user_team[i] <- choice
      break
    }
  }
}

cat("\nYour team is now locked in:\n")
cat(paste0("-", user_team,collapse = "\n"),"\n")


#Creating Opponent's Team

if (difficulty_level == "easy"){
  opponent_pool <- subset(gen1_pokemon, Evolution == "Basic" & Total < 350) #easy difficulty ratings
  
} else if (difficulty_level == "normal"){
  opponent_pool <- subset(gen1_pokemon, Total > 400 & Total < 500 & Evolution != "Basic") #normal difficulty ratings
  
} else if (difficulty_level == "hard"){
  high_stats <- quantile(gen1_pokemon$Total, .9)
  opponent_pool <- subset(gen1_pokemon, Total >= high_stats | Evolution == "Mega" | Legendary == "True") #hard difficulty ratings
  
}

opponent_team_df <- opponent_pool[sample(nrow(opponent_pool),3),]

cat("\nYour opponent today, Red, has also submitted their team to the fight card:\n")
cat(paste0("-", toupper(opponent_team_df$Name), collapse = "\n"),"\n")
cat(paste0("\n------------------------------------------------\n"))
cat(paste0("LET THE DEATHMATCH BEGIN!"))

#Storing user's pokemon stats in their own data frames 

user_team_df <- gen1_pokemon[toupper(gen1_pokemon$Name) %in% user_team, ]
user_team_df <- user_team_df[match(user_team, toupper(user_team_df$Name)), ]


#storing user and opponent stats

user_hp <- user_team_df$HP
user_atk <- user_team_df$Attack
user_def <- user_team_df$Defense
user_spAtk <- user_team_df$Sp..Atk
user_spDef <- user_team_df$Sp..Def
user_speed <- user_team_df$Speed

opponent_hp <- opponent_team_df$HP
opponent_atk <- opponent_team_df$Attack
opponent_def <- opponent_team_df$Defense
opponent_spAtk <- opponent_team_df$Sp..Atk
opponent_spDef <- opponent_team_df$Sp..Def
opponent_speed <- opponent_team_df$Speed


#Function for move execution
execute_move <- function(move, attacker, defender, defender_hp, type_chart){
  if (move == 3 && identical(attacker, user_team_df[user_index, ])) { #option for switching pokemon
    repeat {
      cat("\nChoose a Pokémon to switch to:\n")
      for (i in 1:3) {
        status <- if (user_hp[i] <= 0) " (Fainted)" else ""
        selected <- if (i == user_index) " [Current]" else ""
        cat(i, ": ", user_team_df[i, "Name"], status, selected, "\n", sep = "")
      }
      
      choice <- readline(prompt = "Enter the number of the Pokémon to switch to ('q' to quit): ")
      
      #Quit check
      if (tolower(choice) %in% c("q","quit")){
        stop("GAME ENDED BY USER.")
      }else{
        choice <- as.integer(choice)
      }
      
      if (!is.na(choice) && choice %in% 1:3 && user_hp[choice] > 0 && choice != user_index) {
        user_index <<- choice  
        cat("You switched to ", user_team_df[user_index, "Name"], "!\n", sep = "")
        return(defender_hp)  
      }
    }
  }
  
  attack_stat <- if (move == 2) attacker$Sp..Atk else attacker$Attack 
  defense_stat <- if (move == 2) defender$Sp..Def else defender$Defense
  
  base_damage <- max(10, round((attack_stat / defense_stat) * 15 * runif(1, 0.85, 1.15))) #includes some variability in base damage and a minimum of 10 damage
  
  #creating variables for strengths and weaknesses
  
  atk_type1 <- attacker$Type.1
  if (is.na(attacker$Type.2)){
    atk_type2 <- ""
  } else {
    atk_type2 <- attacker$Type.2
  }
  
  def_type1 <- defender$Type.1
  if (is.na(defender$Type.2)){
    def_type2 <- ""
  } else {
    def_type2 <- defender$Type.2
  }
  def_types <- c(def_type1,def_type2)
  
  #Combining attack type charts for type 1 and type 2
  strong_types <- c(type_chart[[atk_type1]]$strong, type_chart[[atk_type2]]$strong)
  weak_types <- c(type_chart[[atk_type1]]$weak, type_chart[[atk_type2]]$weak)
  no_effect_types <- c(type_chart[[atk_type1]]$no_effect, type_chart[[atk_type2]]$no_effect)
  
  multiplier <- 1
  if (any(def_types %in% strong_types) && move == 2) { #multiplier for "strong" moves
    multiplier <- 2
  }
  if (any(def_types %in% weak_types) && move == 2) { #multiplier for "weak" moves
    multiplier <- 0.5
  }
  if (any(def_types %in% no_effect_types)  && move == 2) { #multiplier for "no effect" moves
    multiplier <- 0
  }
  
  damage <- round(base_damage * multiplier)
  
  cat(paste0("\n",attacker$Name, " uses ", if (move==2) "Special Attack " else "Attack " , "and it deals ", damage, " damage!\n"))
  
  return(max(0, defender_hp - damage))
}

user_index <- 1
opponent_index <- 1

get_next_alive_index <- function(hp_vector) { #helper function for switching pokemon after one dies
  for (i in seq_along(hp_vector)) {
    if (hp_vector[i] > 0) {
      return(i)
    }
  }
  return(NULL) #all fainted
}


#Turn Loop
while (any(user_hp > 0) && any(opponent_hp > 0)){ #while loop that continues until at least one team's data frame has 0 health 
  
  #the current pokemon in fight sequence
  user_pokemon <- user_team_df[user_index,]
  opponent_pokemon <- opponent_team_df[opponent_index,]
  
  #the current HP Values
  user_current_hp <- user_hp[user_index]
  opponent_current_hp <- opponent_hp[opponent_index]
  
  cat("\n------------------------------------------------\n")
  cat(paste0("Your ", user_pokemon$Name, " (HP: ", user_current_hp, ") vs Red's ", opponent_pokemon$Name, " (HP: ", opponent_current_hp, ")\n")) #will always update HP after each turn
  
  #Move Selection
  user_move = ""
  while (!(user_move %in% c("1","2","3"))){
    cat("\nChoose your action:\n1. Attack\n2. Special Attack (uses type advantage)\n3. Switch Pokémon\n")
    user_move <- readline(prompt = "Enter 1, 2, or 3 ('q' to quit):")
    
    #Quit check
    if (tolower(user_move) %in% c("q","quit")){
      stop("GAME ENDED BY USER.")
    }
  }
  
  opponent_move <- sample(c("1", "2"), 1, prob = c(0.6, 0.4))
  
  user_first <- user_pokemon$Speed >= opponent_pokemon$Speed #speed determines who attacks first
  
  #Move order when user has higher speed
  if (user_first) {
    opponent_current_hp <- execute_move(user_move, user_pokemon, opponent_pokemon, opponent_current_hp, type_chart)
    opponent_hp[opponent_index] <- opponent_current_hp  
    
    if (opponent_current_hp == 0) {
      cat(paste0("\nYou've finished off Red's ", opponent_pokemon$Name, ", and the crowd goes wild!\n"))
      opponent_index <- get_next_alive_index(opponent_hp)
      if (is.null(opponent_index)) {
        cat("\n------------------------------------------------------------------------------------\n")
        cat("WOW! You've managed to defeat Red! This means you're the new Pokémon Fight Club champion!\nGAMEOVER\n")
        break
      }
      next
    }
    
    user_current_hp <- execute_move(opponent_move, opponent_pokemon, user_pokemon, user_current_hp, type_chart)
    user_hp[user_index] <- user_current_hp  #updates data frame's health column
    
    if (user_current_hp == 0) {
      cat(paste0("\nYour ", user_pokemon$Name, " could not survive Red's attack :(\n"))
      user_index <- get_next_alive_index(user_hp)
      if (is.null(user_index)) {
        cat("\n-------------------------------------------------------------------\n")
        cat("All your Pokémon have sadly, but rightously, passed away... Red wins :(\nGAME OVER\n")
        break
      }
      next
    }
    
    #Move order when opponent has higher speed
  } else {
    user_current_hp <- execute_move(opponent_move, opponent_pokemon, user_pokemon, user_current_hp, type_chart)
    user_hp[user_index] <- user_current_hp #updates data frame's health column
    
    if (user_current_hp == 0) {
      cat(paste0("Your ", user_pokemon$Name, " could not survive Red's attack :(\n"))
      user_index <- get_next_alive_index(user_hp)
      if (is.null(user_index)) {
        cat("\n-------------------------------------------------------------------\n")
        cat("All your Pokémon have sadly, but rightously, passed away... Red wins :(\nGAME OVER\n")
        break
      }
      
      # win check
      if (all(user_hp <= 0)) {
        cat("\n-------------------------------------------------------------------\n")
        cat("All your Pokémon have sadly, but rightously, passed away... Red wins :(\nGAME OVER\n")
        break
      }
      if (all(opponent_hp <= 0)) {
        cat("\n------------------------------------------------------------------------------------\n")
        cat("WOW! You've managed to defeat Red! This means you're the new Pokémon Fight Club champion!\nGAMEOVER\n")
        break
      }
      next
    }
    
    opponent_current_hp <- execute_move(user_move, user_pokemon, opponent_pokemon, opponent_current_hp, type_chart)
    opponent_hp[opponent_index] <- opponent_current_hp  
    
    if (opponent_current_hp == 0) {
      cat(paste0("You've finished off Red's ", opponent_pokemon$Name, ", and the crowd goes wild!\n"))
      opponent_index <- get_next_alive_index(opponent_hp)
      if (is.null(opponent_index)) {
        cat("\n------------------------------------------------------------------------------------\n")
        cat("WOW! You've managed to defeat Red! This means you're the new Pokémon Fight Club champion!\nGAMEOVER\n")
        break
      }
      next
    }
  }
}
  
  





