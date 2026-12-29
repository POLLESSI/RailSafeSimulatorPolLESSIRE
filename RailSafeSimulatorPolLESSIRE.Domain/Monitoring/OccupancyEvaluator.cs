namespace RailSafeSimulatorPolLESSIRE.Domain.Monitoring
{
    public static class OccupancyEvaluator
    {
        public enum OccupancyState
        {
            Unknown = 0,
            Unoccupied = 1,
            Occupied = 2
        }

        public static OccupancyState Evaluate(bool? presence, bool isMeasurementValid, bool isTelemetryAvailable)
        {
            if (!isMeasurementValid || !isTelemetryAvailable || presence is null)
            {
                return OccupancyState.Unknown;
            }

            return presence.Value ? OccupancyState.Occupied : OccupancyState.Unoccupied;
        }
    }
}
