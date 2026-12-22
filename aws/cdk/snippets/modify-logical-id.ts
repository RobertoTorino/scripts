import * as cdk from 'aws-cdk-lib';
import { IConstruct } from 'constructs';

export class ModifyLogicalIdAspect implements cdk.IAspect {
    private readonly oldLogicalId: string;
    private readonly newLogicalId: string;

    constructor(oldLogicalId: string, newLogicalId: string) {
        this.oldLogicalId = oldLogicalId;
        this.newLogicalId = newLogicalId;
    }

    visit(node: IConstruct): void {
        if (node instanceof cdk.CfnResource) {
            if (cdk.Fn.ref(node.logicalId) === this.oldLogicalId) {
                node.overrideLogicalId(this.newLogicalId);
            }
        }
    }
}

// Apply the custom aspect to change the logical ID
Aspects.of(this).add(new ModifyLogicalIdAspect('ServiceLBE9A1ADBC', 'ServiceLBCBDA1A9E'));
}
}
