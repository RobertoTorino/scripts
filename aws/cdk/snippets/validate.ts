const stackName = aws_cloudformation.CfnStack.name;
const VALID_STACK_NAME_REGEX = /^[A-Za-z][A-Za-z0-9-]*$/;

if (nonprodMonitoringStack.stackName.length > 128) {
    throw new Error(`Stack name must be <= 128 characters. Stack name: '${nonprodMonitoringStack.stackName}'`);
}

if (!VALID_STACK_NAME_REGEX.test((nonprodMonitoringStack.stackName))) {
    throw new Error(`Stack name must match the regular expression: ${VALID_STACK_NAME_REGEX.toString()}, got '${nonprodMonitoringStack.stackName}'`);
}

/**
 * Validate the given name of a pipeline component. Pipeline component names all have the same restrictions.
 * This can be used to validate the name of all components of a pipeline.
 */
// export declare function validateName(thing: string, name: string | undefined): void;
// export declare function validateArtifactName(artifactName: string | undefined): void;
// export declare function validateNamespaceName(namespaceName: string | undefined): void;
