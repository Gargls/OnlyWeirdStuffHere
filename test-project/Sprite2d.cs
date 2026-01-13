using Godot;


public partial class Sprite2d : Sprite2D
{
	[ExportGroup("Shmovement")]
	[Export]
	public float Speed = 100f;
	[Export]
	public float Somefuckingvalue = 123f;
}

public partial class Sprite2d : Sprite2D
{
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		GD.Print("Sprite2D is ready!");
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
		if (Input.IsActionPressed("move_right"))
		{
			Position += new Vector2(Speed * (float)delta, 0);
		}
		if (Input.IsActionPressed("move_left"))
		{
			Position += new Vector2(-Speed * (float)delta, 0);
		}
		if (Input.IsActionPressed("move_up"))
		{
			Position += new Vector2(0, -Speed * (float)delta);
		}
		if (Input.IsActionPressed("move_down"))
		{
			Position += new Vector2(0, Speed * (float)delta);
		}
		GD.Print("Stuff", Position);
	}
}
