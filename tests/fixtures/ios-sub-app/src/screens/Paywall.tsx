import Purchases from 'react-native-purchases';
import { Text, Pressable, View } from 'react-native';

export function Paywall({ onDone }: { onDone: () => void }) {
  const buy = async () => {
    const offerings = await Purchases.getOfferings();
    await Purchases.purchasePackage(offerings.current!.annual!);
    onDone();
  };
  return (
    <View>
      <Text>Sleep better tonight</Text>
      <Text>Start your FREE trial</Text>
      <Text>$29.99/year</Text>
      <Pressable onPress={buy}><Text>Continue</Text></Pressable>
    </View>
  );
}
