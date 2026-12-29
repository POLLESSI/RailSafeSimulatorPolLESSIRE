using RailSafeSimulatorPolLESSIRE.Domain.Monitoring;
using Xunit;
using static RailSafeSimulatorPolLESSIRE.Domain.Monitoring.OccupancyEvaluator;

namespace RailSafeSimulatorPolLESSIRE.Domain.Tests.Monitoring;

public sealed class OccupancyEvaluatorTests
{
    [Theory]
    [Trait("Requirement", "REQ-007")]
    [Trait("TestId", "TEST-007")]

    [InlineData(true, true, true,
        OccupancyState.Occupied)]

    [InlineData(false, true, true,
        OccupancyState.Unoccupied)]

    [InlineData(true, false, true,
        OccupancyState.Unknown)]

    [InlineData(false, false, true,
        OccupancyState.Unknown)]

    [InlineData(true, true, false,
        OccupancyState.Unknown)]

    [InlineData(false, true, false,
        OccupancyState.Unknown)]

    [InlineData(null, true, true,
        OccupancyState.Unknown)]

    public void Evaluate_ShouldReturnExpectedState(bool? presence, bool isMeasurementValid, bool isTelemetryAvailable, OccupancyState expected)
    {
        var result = OccupancyEvaluator.Evaluate(presence, isMeasurementValid, isTelemetryAvailable);

        Assert.Equal(expected, result);
    }
}