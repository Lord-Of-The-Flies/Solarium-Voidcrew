import { useState } from 'react';
import { Btn, Frame, Put, TOP, useGrid } from './term';
import type { ShipFaction, ShipSubfaction } from './types';

export function Affiliations(props: {
  factions: ShipFaction[];
  onSelect: (faction: ShipFaction, subfaction: ShipSubfaction) => void;
}) {
  const { cols, rows } = useGrid();
  const [selected, setSelected] = useState('');
  const faction = props.factions.find((entry) => entry.id === selected);
  return (
    <>
      <Frame x={0} y={TOP} w={cols} h={rows - TOP - 1} title="FACTION / SUBFACTION" />
      {props.factions.map((entry, i) => (
        <Btn key={entry.id} x={3} y={TOP + 2 + i * 2}
          label={entry.name} lit={selected === entry.id}
          onClick={() => setSelected(entry.id)} />
      ))}
      {faction?.subfactions.map((entry, i) => (
        <Btn key={entry.id} x={Math.floor(cols / 2)} y={TOP + 2 + i * 2}
          label={`${entry.name} (${entry.prefix})`}
          onClick={() => props.onSelect(faction, entry)} />
      ))}
      <Put x={3} y={rows - 4} cls="dim">Choose a faction, then a subfaction.</Put>
    </>
  );
}
