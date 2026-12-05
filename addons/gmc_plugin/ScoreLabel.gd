@tool
extends MPFVariable

var score_value:int = 0
  
func update_text(value) -> void:
  if value == 0:
    self.text = "00"
  else: #Scroll into score 
    for i in range(score_value, value + 1, 100):
      self.text = MPF.util.comma_sep(i)
      await get_tree().create_timer(0.01).timeout
  score_value = value 
  
