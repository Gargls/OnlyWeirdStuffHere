using Godot;
using System;


public partial class TestReadyProcess : Node
{
	private float _time;

	public override void _Ready()
	{
		GD.Print("READY called ✔");
	}

	public override void _Process(double delta)
	{
		_time += (float)delta;

		if (_time >= 1.0f)
		{
			GD.Print("PROCESS running... delta =", delta);
			_time = 0f;
		}
	}
}
