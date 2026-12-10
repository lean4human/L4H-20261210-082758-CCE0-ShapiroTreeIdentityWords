-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.SupportForestMoments.ShapiroTreeIdentityWords

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, ShapiroTreeWords.edgeSwap,
    ShapiroTreeWords.noncrossingDoubleOccurrence, ShapiroTreeWords.crossing,
    D5.S3.Combinatorics.Graph.SupportForestMoments.ShapiroTreeIdentityWords.claim,
    D5.S3.Combinatorics.Graph.SupportForestMoments.ShapiroTreeIdentityWords.NoncrossingDoubleOccurrence,
    D5.S3.Combinatorics.Graph.SupportForestMoments.SupportAndEdgeWordReflection.edgeSwap,
    D5.S1.Words.Patterns.NoncrossingNonnestingGraphRecurrence.Crossing] using
    D5.S3.Combinatorics.Graph.SupportForestMoments.ShapiroTreeIdentityWords.result
