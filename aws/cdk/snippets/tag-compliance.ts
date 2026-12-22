import { Annotations, aws_events, IAspect } from 'aws-cdk-lib';
import { IConstruct } from 'constructs';
import { globalSettings } from './3-notifications-variables-stack';

export class TagCompliance implements IAspect {
    public visit (node: IConstruct): void {
        if (node instanceof aws_events.CfnRule) {
            const eventBridgeRule = node.logicalId;

            // Check if tags are not defined
            const tags = node.node.tryGetContext('Tags') || [];
            if (tags.length === 0) {
                Annotations.of(node).addInfo(`
The ${eventBridgeRule} has no tags! We will apply the tags automatic.
--`);
                // Define the tags
                const newTags = [
                    { key: 'Stage', value: 'prod' },
                    { key: 'Application', value: globalSettings.application }
                ];

                // Add the tags to the resource
                node.addOverride('Properties.Tags', newTags);
            }
        }
    }
}


// import { Annotations, aws_events, IAspect, Tags } from 'aws-cdk-lib';
// import { IConstruct } from 'constructs';
// import { globalSettings } from './3-notifications-variables-stack';
//
// export class TagCompliance implements IAspect {
//     constructor () {
//     }
//
//     public visit (node: IConstruct): void {
//         if (node instanceof aws_events.CfnRule) {
//             const eventBridgeRule = node.logicalId;
//             Annotations.of(node).addWarning(`
//     The ${eventBridgeRule} has no tags! We will apply the tags automatic.
// --`);
//             // Apply the tags using the AWS CDK Tag class
//             Tags.of(node).add('Stage', 'prod');
//             Tags.of(node).add('Application', globalSettings.application);
//         }
//     }
// }

