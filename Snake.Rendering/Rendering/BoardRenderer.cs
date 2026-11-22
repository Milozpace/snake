
namespace Snake.Rendering;

using System.Collections.Immutable;
using Snake.Config;
using Snake.Core.Primitives;
using Snake.Rendering.Skin;
using Snake.Views;

public class BoardRenderer(GameConfig config, SkinConfig skinConfig)
{
    private readonly (int X, int Y)[] _boundaryCells =
    [.. (
        from y in Enumerable.Range(0, config.MapHeight - 1)
        from x in Enumerable.Range(0, config.MapWidth - 1)
        where (
            x == 0 ||
            y == 0 ||
            x == config.MapWidth - 1 ||
            y == config.MapHeight - 1
        )
        select (X:x, Y:y)
    )];


    public void DrawMap(CanvasPainter canvas)
    {
        foreach (var (x, y) in _boundaryCells)
        {
            canvas.DrawMapCell(x, y, ConsoleColor.DarkGray);
        }
    }

    public void DrawFood(
        CanvasPainter canvas,
        ImmutableArray<Point> foods)
    {
        foreach (Point food in foods)
        {
            canvas.DrawMapCell(
                food.X,
                food.Y,
                ConsoleColor.Yellow);
        }
    }

    public void DrawSnakes(
        CanvasPainter canvas,
        ImmutableArray<PlayerFrame> players)
    {
        foreach (PlayerFrame player in players)
        {
            DrawSnake(canvas, player);
        }
    }

    private void DrawSnake(
        CanvasPainter canvas,
        PlayerFrame player)
    {
        if (player.Body.IsEmpty)
            return;

        SnakeSkin skin = player.Id switch
        {
            1 => skinConfig.Player1,
            2 => skinConfig.Player2,
            _ => throw new ArgumentOutOfRangeException(
                nameof(player.Id))
        };

        Point head = player.Body[0];

        canvas.DrawMapCell(
            head.X,
            head.Y,
            skin.HeadColor);

        foreach (Point segment in player.Body.Skip(1))
        {
            canvas.DrawMapCell(
                segment.X,
                segment.Y,
                skin.BodyColor);
        }
    }
}
