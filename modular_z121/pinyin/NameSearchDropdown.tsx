import { type ComponentRef, useRef, useState } from 'react';
import { Dropdown, Floating, Icon, Input } from 'tgui-core/components';
import { unit } from 'tgui-core/ui';
import { matchesName } from './index';

type Props = {
  options: string[];
  selected: string | undefined;
  onSelected: (value: string) => void;
  placeholder: string;
  width?: string | number;
};

export function NameSearchDropdown(props: Props) {
  if (!props.options.some((label) => /\P{ASCII}/u.test(label))) {
    return <Dropdown {...props} searchInput />;
  }
  return <ChineseNameDropdown {...props} />;
} // 自定义修改：纯英文标识列表仍用原有下拉框，只在中文名称列表启用拼音 BUBBER EDIT

function ChineseNameDropdown(props: Props) {
  const { options, selected, onSelected, placeholder, width = 15 } = props;
  const [query, setQuery] = useState('');
  const [open, setOpen] = useState(false);
  const popup = useRef<ComponentRef<typeof Floating>>(null);
  const selectedEntry = useRef<HTMLDivElement>(null);
  const visible = query
    ? options.filter((label) => matchesName(label, query))
    : options;

  return (
    <div className="Dropdown">
      <Floating
        ref={popup}
        closeAfterInteract
        contentAutoWidth
        contentClasses="Dropdown__menu--wrapper"
        onOpenChange={setOpen}
        onMounted={() =>
          selectedEntry.current?.scrollIntoView({ block: 'nearest' })
        }
        content={
          <div className="Dropdown__menu">
            {!visible.length && (
              <div className="Dropdown__menu--entry">没有匹配项</div>
            )}
            {visible.map((value) => (
              <div
                key={value}
                ref={value === selected ? selectedEntry : undefined}
                className={`Dropdown__menu--entry${value === selected ? ' selected' : ''}`}
                onMouseDown={(event) => event.preventDefault()}
                onClick={() => {
                  onSelected(value);
                  setQuery('');
                }}
              >
                {value}
              </div>
            ))}
          </div>
        }
      >
        <div className="Dropdown__input-wrapper" style={{ width: unit(width) }}>
          <Input
            className="Dropdown__input"
            placeholder={placeholder}
            fluid
            alwaysUpdate
            value={query}
            onChange={setQuery}
            onKeyDown={(event) => {
              if (event.key === ' ') event.stopPropagation();
            }}
            onBlur={() => setQuery('')}
            onEnter={(value) => {
              if (value && visible.length) onSelected(visible[0]);
              popup.current?.close();
            }}
          />
          <div className="Dropdown__input-chevron">
            <Icon
              className={`Dropdown__icon Dropdown__icon--arrow${open ? ' open' : ''}`}
              name="chevron-down"
            />
          </div>
        </div>
      </Floating>
    </div>
  );
}
