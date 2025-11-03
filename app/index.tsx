import React, { useMemo, useState } from 'react';
import {
  Button,
  FlatList,
  NativeModules,
  SafeAreaView,
  StyleSheet,
  Text,
  TouchableOpacity,
  View,
} from 'react-native';

const { RCTWidgetUpdater } = (NativeModules as any);

const SIGNS = [
  'aries','taurus','gemini','cancer','leo','virgo',
  'libra','scorpio','sagittarius','capricorn','aquarius','pisces'
];

export default function SelectSignScreen() {
  const [selected, setSelected] = useState<string>('aries');

  const signs = useMemo(
    () => SIGNS.map((s) => ({ key: s, label: s.charAt(0).toUpperCase() + s.slice(1) })),
    []
  );

  const save = () => {
    RCTWidgetUpdater?.setSign(selected);
    console.log(RCTWidgetUpdater);
    console.log('[JS] setSign called with', selected);
  };

  const Item = ({ item, label }: { item: string; label: string }) => (
    <TouchableOpacity
      onPress={() => setSelected(item)}
      style={[
        styles.item,
        selected === item && styles.itemSelected,
      ]}>
      <Text style={[styles.itemText, selected === item && styles.itemTextSelected]}>
        {label}
      </Text>
    </TouchableOpacity>
  );

  return (
    <SafeAreaView style={styles.container}>
      <Text style={styles.title}>Select your zodiac sign</Text>
      <FlatList
        data={signs}
        keyExtractor={(s) => s.key}
        renderItem={({ item }) => <Item item={item.key} label={item.label} />}
        contentContainerStyle={styles.list}
      />
      <View style={{ height: 12 }} />
      <Button title={`Save sign: ${selected}`} onPress={save} />
      <View style={{ height: 8 }} />
      <Text style={styles.note}>
        After saving, add the widget on your Home Screen. It refreshes daily just after midnight.
      </Text>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, padding: 20 },
  title: { fontSize: 22, fontWeight: '700', marginBottom: 12 },
  list: { paddingBottom: 8 },
  item: {
    padding: 12,
    borderWidth: 1,
    borderRadius: 10,
    marginBottom: 8,
    backgroundColor: 'white',
    borderColor: '#ddd',
  },
  itemSelected: {
    backgroundColor: '#e6f0ff',
    borderColor: '#9fc2ff',
  },
  itemText: { fontSize: 16, fontWeight: '400' },
  itemTextSelected: { fontWeight: '700' },
  note: { opacity: 0.7 },
});