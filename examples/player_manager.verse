
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

# Player lifecycle and score tracking manager
player_manager := class(creative_device):

    @editable
    ScoreButton : button_device = button_device{}

    @editable
    PointsPerPress : int = 10

    var PlayerScores : [player]int = map{}

    OnBegin<override>()<suspends>:void =
        Playspace := GetPlayspace()

        # Subscribe to player lifecycle events
        Playspace.PlayerAddedEvent().Subscribe(OnPlayerJoined)
        Playspace.PlayerRemovedEvent().Subscribe(OnPlayerLeft)

        # Register players already present in the session
        for (ExistingPlayer : Playspace.GetPlayers()):
            OnPlayerJoined(ExistingPlayer)

        # Subscribe to the scoring button
        ScoreButton.InteractedWithEvent.Subscribe(OnScoreButtonPressed)

    OnPlayerJoined(NewPlayer : player):void =
        # Prevent resetting an existing player's score
        if (ExistingScore := PlayerScores[NewPlayer]):
            Print("Player already registered.")
        else:
            if (set PlayerScores[NewPlayer] = 0):
                Print("Initialized score for joining player.")

    OnPlayerLeft(LeavingPlayer : player):void =
        # Rebuild the map without the disconnected player
        var UpdatedScores : [player]int = map{}
        var CopiedEntries : int = 0

        for (Key -> Val : PlayerScores, Key <> LeavingPlayer):
            if (set UpdatedScores[Key] = Val):
                set CopiedEntries += 1

        set PlayerScores = UpdatedScores

        Print("Player removed. Preserved {CopiedEntries} score entries.")

    OnScoreButtonPressed(Agent : agent):void =
        if (Player := player[Agent]):
            if (CurrentScore := PlayerScores[Player]):
                NewScore := CurrentScore + PointsPerPress

                if (set PlayerScores[Player] = NewScore):
                    Print("Updated player score: {NewScore}")
            else:
                Print("Player score not initialized.")
