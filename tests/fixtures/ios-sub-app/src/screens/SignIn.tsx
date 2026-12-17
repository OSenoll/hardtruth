import { GoogleSignin } from '@react-native-google-signin/google-signin';
import { supabase } from '../supabase';

export async function signInWithGoogle() {
  await GoogleSignin.hasPlayServices();
  const { data } = await GoogleSignin.signIn();
  return supabase.auth.signInWithIdToken({ provider: 'google', token: data!.idToken! });
}
