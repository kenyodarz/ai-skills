# Especificación de API (Referencia Técnica)

> **Cuadrante:** Referencia (Información técnica exacta, neutral y exhaustiva).
> **URL Base:** `https://api.example.com/{{SERVICE_NAME}}/v1`

---

## Índice de Endpoints

| Método | Ruta | Descripción | Autenticación |
| :--- | :--- | :--- | :---: |
| `POST` | `/v1/transactions` | Crear o registrar una nueva transacción | Bearer JWT |
| `GET` | `/v1/transactions/{id}` | Consultar el estado de una transacción por ID | Bearer JWT |

---

## 1. `POST /v1/transactions`

Registra una nueva transacción financiera para el cliente autenticado.

### Encabezados (Headers)

| Header | Tipo | Obligatorio | Descripción |
| :--- | :--- | :---: | :--- |
| `Authorization` | String | Sí | Token Bearer (`Bearer eyJhbGci...`) |
| `X-Idempotency-Key` | String (UUID) | Sí | Llave de idempotencia única para prevenir ejecuciones dobles |
| `Content-Type` | String | Sí | `application/json` |

### Cuerpo de Solicitud (Request Body)

```json
{
  "account_number": "9876543210",
  "amount": 150000.00,
  "currency": "COP",
  "description": "Pago de servicios públicos",
  "recipient": {
    "bank_code": "007",
    "account_number": "1234567890"
  }
}
```

#### Parámetros del Body

| Campo | Tipo | Requerido | Restricciones / Formato |
| :--- | :--- | :---: | :--- |
| `account_number` | String | Sí | Longitud 10-16 dígitos numéricos. |
| `amount` | Number | Sí | Positivo estricto, hasta 2 decimales. |
| `currency` | String | Sí | Código ISO 4217 de 3 letras (`COP`, `USD`). |
| `recipient.bank_code` | String | Sí | Código de entidad bancaria compensatoria ACH (3 dígitos). |

### Respuestas

#### `201 Created`
Transacción creada satisfactoriamente.

```json
{
  "transaction_id": "tx_998877665544",
  "status": "PENDING_APPROVAL",
  "created_at": "2026-10-06T14:30:00Z"
}
```

#### `400 Bad Request`
Errores de validación de campos.

```json
{
  "error_code": "INVALID_PAYLOAD",
  "message": "El campo 'amount' debe ser mayor a cero",
  "details": [
    {
      "field": "amount",
      "issue": "must be strictly positive"
    }
  ]
}
```

#### `409 Conflict`
Conflicto por violación de idempotencia con payload diferente.

```json
{
  "error_code": "IDEMPOTENCY_CONFLICT",
  "message": "La llave X-Idempotency-Key ya fue utilizada con un cuerpo de solicitud diferente"
}
```
