/// Minigame Utilities - Common patterns and reference implementations

/// MINIGAME CONTRACT CHECKLIST:
/// Every minigame MUST have:
/// 1. Variable: state (using enum for state machine)
/// 2. Variable: result (holds game result)
/// 3. Variable: encounter_ref (reference to EncounterController)
/// 4. Function: endGame(_success) that calls encounter_ref.returnFromMinigame()
/// 
/// Minigames MUST NOT:
/// - Change rooms directly
/// - Modify EncounterController state directly (except via result callback)
/// - Create global systems
/// - Be hardcoded into controller
