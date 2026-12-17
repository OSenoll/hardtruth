import * as Notifications from 'expo-notifications';
import { useEffect } from 'react';
import { Text, View } from 'react-native';

export function Onboarding() {
  useEffect(() => { Notifications.requestPermissionsAsync(); }, []);
  return (
    <View>
      <Text>Welcome to SleepTide</Text>
      <Text>Step 1 of 9</Text>
    </View>
  );
}
