// since CDK v2.1 the codepipeline.Pipeline class does not expose the DisableInboundStageTransitions property.
// but the Level1 CfnPipeline class it builds on still has it.
// Resource is the CfnPipeline construct's id, assigned in the Pipeline's constructor implementation.

// option 1: reach into codepipeline.Pipeline's implementation to get a reference to its CfnPipeline.
// the pipeline has a CfnPipeline child node named 'Resource', we know this by looking in the Pipeline constructor's source code.
// once we have a reference to the CfnPipeline using pipeline.node.findChild('Resource')
// we add the disabled stage to it as a property override in this format {StageName:  Reason:} format.

const cfnPipeline = pipeline.node.findChild('Resource') as codepipeline.CfnPipeline;

cfnPipeline.addPropertyOverride('DisableInboundStageTransitions', [
    {
        StageName: 'Stage2',
        Reason: 'No particular reason',
    },
]);

// option 2: instantiate a Level1 CfnPipeline, which accepts a disableInboundStageTransitions property.

CfnPipelineProps
    disableInboundStageTransitions: [{
    reason: 'reason',
    stageName: 'stageName',
}],

// resource is the name of the CfnPipeline's child node, disable a stage transition by passing a stage name to a L1 CfnPipeline.
// option 2 does this directly by creating one, so using a L2 Pipeline, seems to be easier.
