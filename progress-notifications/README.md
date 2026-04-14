# progress-notifications

dd

## Install

To use npm

```bash
npm install progress-notifications
````

To use yarn

```bash
yarn add progress-notifications
```

Sync native files

```bash
npx cap sync
```

## API

<docgen-index>

* [`show(...)`](#show)
* [`update(...)`](#update)
* [`complete(...)`](#complete)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### show(...)

```typescript
show(options: { id: number; title?: string; body?: string; }) => Promise<void>
```

| Param         | Type                                                        |
| ------------- | ----------------------------------------------------------- |
| **`options`** | <code>{ id: number; title?: string; body?: string; }</code> |

--------------------


### update(...)

```typescript
update(options: { id: number; progress: number; }) => Promise<void>
```

| Param         | Type                                           |
| ------------- | ---------------------------------------------- |
| **`options`** | <code>{ id: number; progress: number; }</code> |

--------------------


### complete(...)

```typescript
complete(options: { id: number; }) => Promise<void>
```

| Param         | Type                         |
| ------------- | ---------------------------- |
| **`options`** | <code>{ id: number; }</code> |

--------------------

</docgen-api>
