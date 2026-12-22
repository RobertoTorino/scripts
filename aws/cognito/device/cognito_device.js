import fetch from 'node-fetch';
import { LocalStorage } from 'node-localstorage';
import {AuthenticationDetails, CognitoUser, CognitoUserPool} from "amazon-cognito-identity-js";

globalThis.fetch = fetch;
globalThis.localStorage = new LocalStorage('./scratch');
new AuthenticationDetails({
  Username: 'philip.van.der.wolf@dpgmedia.nl',
  Password: 'Rotterdam_2000',
});
const userPool = new CognitoUserPool({
  UserPoolId: 'eu-west-1_0h0t1OmCU',
  ClientId: 'h8c3lsmj5b2pddvfbke2io14h',
  AdvancedSecurityDataCollectionFlag: true,
  Storage: globalThis.localStorage,
});

const user = new CognitoUser({
  Username: 'philip.van.der.wolf@dpgmedia.nl',
  Pool: userPool,
});

user.authenticateUser(authDetails, {
  onSuccess: (result) => {
    console.log("Authentication successful!");
    console.log("ID Token:", result.getIdToken().getJwtToken());

    // Try to get device metadata (if new device)
    user.getDevice({
      onSuccess: (deviceData) => {
        console.log("Device metadata found:");
        console.log("Device Key:", deviceData.deviceKey);

        // Confirm the device
        user.confirmDevice(deviceData.deviceKey, deviceData.deviceGroupKey, {
          onSuccess: () => {
            console.log("Device confirmed successfully.");
          },
          onFailure: (err) => {
            console.error("Error confirming device:", err);
          },
        });
      },
      onFailure: () => {
        console.log("No device metadata or device already confirmed.");
      }
    });
  },

  onFailure: (err) => {
    console.error("Authentication failed:", err);
  },
});

