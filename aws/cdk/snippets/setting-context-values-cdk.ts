const app = new cdk.App({
    // setting context in the cdk.App
    context: {
        fromApp: {name: 'John', age: 28},
    },
});

console.log('accessing context', app.node.tryGetContext('fromApp'));
