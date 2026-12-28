# Booking data dictionary

Grain: one published source booking row. All 119,390 rows are retained.

| Prepared field | Source or derivation |
|---|---|
| BookingID | Generated HB-000001 style row reference; not an original key |
| SourceRow | 1-based source CSV row ordinal (excluding header) |
| Hotel | hotel |
| ArrivalDate | arrival_date_year + arrival_date_month + arrival_date_day_of_month |
| Year | arrival_date_year |
| YearMonth | ArrivalDate formatted YYYY-MM |
| MarketSegment | market_segment |
| DistributionChannel | distribution_channel |
| ChannelGroup | Online TA → Online; Offline TA/TO → Offline; everything else → Other segments |
| ReservedRoom | reserved_room_type (code) |
| AssignedRoom | assigned_room_type (code) |
| Status | reservation_status |
| IsCanceled | is_canceled, including No-Show flags in this file |
| CustomerType | customer_type |
| Country | country; missing displayed as Unknown |
| ADR | adr, source units, negative/outlier values retained |
| WeekdayNights | stays_in_week_nights |
| WeekendNights | stays_in_weekend_nights |
| Nights | WeekdayNights + WeekendNights |
| Adults | adults |
| Children | children; missing retained as null |
| Babies | babies |
| Guests | Adults + Children + Babies; null if Children missing |
| LeadDays | lead_time |
| LeadBand | 0–7, 8–30, 31–90, 91–180, 181+ days |
| LeadBandSort | 0–4 ordering key |
| RepeatGuest | is_repeated_guest |
| Meal | meal, original code |
| DepositType | deposit_type |
| BookingChanges | booking_changes |
| WaitingDays | days_in_waiting_list |
| ParkingSpaces | required_car_parking_spaces |
| SpecialRequests | total_of_special_requests |
| OutcomeDate | reservation_status_date; not the arrival date |
| RoomChanged | 1 when reserved_room_type differs from assigned_room_type |

ChannelStatus is a hidden calculated model column combining ChannelGroup and Status for native legends. The hidden Channel Color measure supplies the fixed palette. Neither creates a new source channel.

Do not derive actual revenue, profit, occupancy, or future cancellation predictions from these metrics without additional source data.