Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083317;
	b=yi03qcdx502jKaka2j2ICa32lG9r6lZAq+l1gvj2/wWHN0jvR/uIATxQitJe0P5QpWtO
	 aaPiSRS+ft44PbiTJh0nteHyY/8LlMzj/c2XbDYBMLqKFKEnU2dSqR/8KjvHRstT62K8j
	 ILE4eUdNl8354vjfpFWayom2jOcHfMIZVjHO6hFyFYZzBgCfUg8JFl+PKPkFaRbekCow9
	 Pwm2VE+2afCwO/yLQFMMMt2uuQPLc3WsmcqYGRJKhYA4z32Nu0eAu7NOhENe4L+mIW9SM
	 Op+HKLfxbwE4qEYkmXjHBRFMOQOZjL9cv8Ya6rEaIL348sDwLKjei6zErJslY5FZi1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083317;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=tP8v/kx7O8F73S43zrBHzAfGmv4HnqkXkRjCqftjelI=;
	b=2VAgDyPhaU9CLBrC3ij6/qICO1EXIzt5aBrddRtsEJhpWc9DP/SdI+e1SXbcGismRoj6
	 uGyyNdhxgOPfeym62/4AigmZjQlB8xDK1G838y9SejVa7mafyw6xwa2rXwSFMhIcs0wNf
	 f47q4CkRQTLJ+Scr4bDRU5cKgUK49I+XSWM0QZiESFM5wEsm7Bywd/FJl3oyyIfNYjdUI
	 BXExbBvx0kTbh6usNX0Fqcw+sofVpn6Zi8wyc8XdpUGCK+rnDaW73h6gDyxdKodOFx7fo
	 iXX5GPSP59kDxJi0v1xykJZ/gROtIprQdp6Z/0NLn9EjCY7chhBntTo7C6wDMs8fZ3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=dCZNkvXG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA82606A31A;
	Thu, 24 Dec 2026 03:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=dCZNkvXG
ARC-Seal: i=1; a=rsa-sha256; t=1798083277; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Z/iSE1Xd7wzmBkm+eOWPiGL13dbtVZoipTxOWKAnbYsbfgINKSGzPQpeuHqoDpKmDd3JSNLvh/9ydn4ox+cGU8I8xOascRCD+3fp1dXAjaO14K35Wa3rH4XHDHYwYrCms2ybBhtyLPoUG7xUvzJV+FEovPaGoAsb2jL6JLqf+UY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798083277; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tP8v/kx7O8F73S43zrBHzAfGmv4HnqkXkRjCqftjelI=; 
	b=js85pfSxOC1PLiBjYUAY8J8F200lINO45xYtEyFwLiOlLFva/I7mE6ti/rYys9275Mh3Z5ed4bj7+oJGJeYKVD4OcExP1TxEFUq7ILqpLGDS4nezsNDZ0Q2QGg7H3N7MgzHKDkqbpmW3jTEVRN0wOQcRPqOYMHxkBNhOQrU5CFE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=dCZNkvXGDY97aSNwCpPmUc10BbjXSoW5qhxYRPgDhvCzE3I6f6tGH0PBbn1aKoUxW9zHNP3da3E1yAjKwCJP5iZfOtM56zJnXOx+qq5RWzxUIhRMgE/egHh5A6BxYwSpRKj1SZ2+V9pNdJv7xQBSjUsGv7rCcXZ0tnxbBxajMks=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=tP8v/kx7O8F73S43zrBHzAfGmv4HnqkXkRjCqftjelI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798083275732655.639951122589;
	Wed, 23 Dec 2026 19:34:35 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/4] HID: hp: Describe the Cloud III Wireless protocol in a struct
Date: Wed, 23 Dec 2026 19:34:17 -0800
Message-ID: <20261224033418.3235929-4-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224033418.3235929-1-brian@bmak.me>
References: <20261224033418.3235929-1-brian@bmak.me>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

The driver assumes the report layout of the Cloud III Wireless
throughout. Other HyperX headsets report the same information, but use a
different header, different commands, and different value offsets.

Move the header, report size, commands, and value offsets to a struct,
so that a headset with a similar protocol only needs a new struct. The
structs are in a table, and driver_data is the index into it.

IDs added through new_id can have any driver_data, so check that it is
within the table. The Cloud III Wireless is at index 0, which keeps it
the default for IDs without driver_data.

No functional change intended.

Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hid/hid-hp.c | 130 ++++++++++++++++++++++++++++---------------
 1 file changed, 84 insertions(+), 46 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 1551a92bb295..fe62e4ff4045 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -21,21 +21,52 @@
 
 #define HYPERX_POLL_INTERVAL_MS (2 * 60 * 1000)
 
-#define HYPERX_REPORT_ID 0x66
-#define HYPERX_PACKET_SIZE 62
+#define HYPERX_PREFIX "HP, Inc "
 
-#define HYPERX_CMD_GET_CONNECTED 0x82
-#define HYPERX_CMD_GET_BATTERY 0x89
-#define HYPERX_CMD_GET_CHARGING 0x8A
+/* Index into hp_headset_infos, used as driver_data */
+enum hp_headset_model {
+	HYPERX_CLOUD_III_WIRELESS,	/* default for IDs added through new_id */
+};
 
-#define HYPERX_RESP_CONNECTED 0x0B
-#define HYPERX_RESP_CHARGING 0x0C
-#define HYPERX_RESP_BATTERY 0x0D
+struct hp_headset_info {
+	/* Start of every report, including the report ID */
+	u8 header[2];
+	u8 header_len;
+	u8 report_size;
 
-#define HYPERX_PREFIX "HP, Inc "
+	/* Requests, which are also used in the reply */
+	u8 get_connected;
+	u8 get_battery;
+	u8 get_charging;
+
+	/* Reports that the headset sends on its own */
+	u8 connected_event;
+	u8 battery_event;
+	u8 charging_event;
+
+	u8 connected_value;
+	u8 battery_level_offset;	/* number of state bytes before the level */
+};
+
+static const struct hp_headset_info hp_headset_infos[] = {
+	[HYPERX_CLOUD_III_WIRELESS] = {
+		.header = { 0x66 },
+		.header_len = 1,
+		.report_size = 62,
+		.get_connected = 0x82,
+		.get_battery = 0x89,
+		.get_charging = 0x8a,
+		.connected_event = 0x0b,
+		.battery_event = 0x0d,
+		.charging_event = 0x0c,
+		.connected_value = 1,
+		.battery_level_offset = 2,
+	},
+};
 
 struct hp_headset_device {
 	struct hid_device *hdev;
+	const struct hp_headset_info *info;
 	struct power_supply *battery;
 	struct power_supply_desc battery_desc;
 
@@ -116,19 +147,20 @@ static int hp_headset_battery_get_property(struct power_supply *psy, enum power_
 
 static int hp_headset_send_command(struct hp_headset_device *drvdata, u8 command)
 {
+	const struct hp_headset_info *info = drvdata->info;
 	struct hid_device *hdev = drvdata->hdev;
 	u8 *buf;
 	int ret;
 
-	buf = kzalloc(HYPERX_PACKET_SIZE, GFP_KERNEL);
+	buf = kzalloc(info->report_size, GFP_KERNEL);
 	if (!buf)
 		return -ENOMEM;
 
-	buf[0] = HYPERX_REPORT_ID;
-	buf[1] = command;
+	memcpy(buf, info->header, info->header_len);
+	buf[info->header_len] = command;
 
-	ret = hid_hw_raw_request(hdev, HYPERX_REPORT_ID, buf, HYPERX_PACKET_SIZE, HID_OUTPUT_REPORT,
-				 HID_REQ_SET_REPORT);
+	ret = hid_hw_raw_request(hdev, info->header[0], buf, info->report_size,
+				 HID_OUTPUT_REPORT, HID_REQ_SET_REPORT);
 
 	if (ret < 0)
 		hid_err(hdev, "hw_raw_request failed (command 0x%02x)\n", command);
@@ -141,11 +173,12 @@ static void hp_headset_poll_work(struct work_struct *work)
 {
 	struct hp_headset_device *drvdata =
 		container_of(work, struct hp_headset_device, poll_work.work);
+	const struct hp_headset_info *info = drvdata->info;
 
-	hp_headset_send_command(drvdata, HYPERX_CMD_GET_CONNECTED);
+	hp_headset_send_command(drvdata, info->get_connected);
 	/* The level makes the status known, so request it last */
-	hp_headset_send_command(drvdata, HYPERX_CMD_GET_CHARGING);
-	hp_headset_send_command(drvdata, HYPERX_CMD_GET_BATTERY);
+	hp_headset_send_command(drvdata, info->get_charging);
+	hp_headset_send_command(drvdata, info->get_battery);
 
 	schedule_delayed_work(&drvdata->poll_work, msecs_to_jiffies(HYPERX_POLL_INTERVAL_MS));
 }
@@ -206,15 +239,14 @@ static void hp_headset_battery_work(struct work_struct *work)
 }
 
 static void
-hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
+hp_headset_parse_battery_event(struct hp_headset_device *drvdata, const u8 *value)
 {
+	u8 offset = drvdata->info->battery_level_offset;
+	u8 level = value[offset];
 	unsigned long flags;
-	u8 state1 = data[2];
-	u8 state2 = data[3];
-	u8 level = data[4];
 
-	/* Battery event is invalid if both states are 0 */
-	if (state1 == 0 && state2 == 0)
+	/* Battery event is invalid if all states are 0 */
+	if (offset && mem_is_zero(value, offset))
 		return;
 
 	if (level > 100)
@@ -237,10 +269,10 @@ hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
 }
 
 static void
-hp_headset_parse_charging_event(struct hp_headset_device *drvdata, u8 *data)
+hp_headset_parse_charging_event(struct hp_headset_device *drvdata, const u8 *value)
 {
 	unsigned long flags;
-	bool charging = (data[2] == 1);
+	bool charging = (value[0] == 1);
 
 	spin_lock_irqsave(&drvdata->lock, flags);
 
@@ -255,11 +287,11 @@ hp_headset_parse_charging_event(struct hp_headset_device *drvdata, u8 *data)
 }
 
 static void
-hp_headset_parse_connected_event(struct hp_headset_device *drvdata, u8 *data)
+hp_headset_parse_connected_event(struct hp_headset_device *drvdata, const u8 *value)
 {
 	unsigned long flags;
 	bool state_changed = false;
-	bool connected = (data[2] == 1);
+	bool connected = (value[0] == drvdata->info->connected_value);
 
 	spin_lock_irqsave(&drvdata->lock, flags);
 
@@ -292,10 +324,14 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	unsigned long flags;
 	int ret;
 
+	if (id->driver_data >= ARRAY_SIZE(hp_headset_infos))
+		return -EINVAL;
+
 	drvdata = devm_kzalloc(&hdev->dev, sizeof(*drvdata), GFP_KERNEL);
 	if (!drvdata)
 		return -ENOMEM;
 	drvdata->hdev = hdev;
+	drvdata->info = &hp_headset_infos[id->driver_data];
 	drvdata->is_connected = false;
 	drvdata->is_charging = false;
 	drvdata->battery_level = -1;
@@ -359,32 +395,33 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 static int hp_raw_event(struct hid_device *hdev, struct hid_report *report, u8 *data, int size)
 {
 	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
+	const struct hp_headset_info *info;
+	const u8 *value;
+	int min_size;
+	u8 command;
 
 	if (!drvdata)
 		return 0;
 
-	if (size < 5 || data[0] != HYPERX_REPORT_ID)
+	info = drvdata->info;
+
+	/* Header, command, and a value that reaches up to the battery level */
+	min_size = info->header_len + 1 + info->battery_level_offset + 1;
+	if (size < min_size)
 		return 0;
 
-	switch (data[1]) {
-	case HYPERX_CMD_GET_CONNECTED:
-	case HYPERX_RESP_CONNECTED:
-		hp_headset_parse_connected_event(drvdata, data);
-		break;
+	if (memcmp(data, info->header, info->header_len))
+		return 0;
 
-	case HYPERX_CMD_GET_BATTERY:
-	case HYPERX_RESP_BATTERY:
-		hp_headset_parse_battery_event(drvdata, data);
-		break;
+	command = data[info->header_len];
+	value = &data[info->header_len + 1];
 
-	case HYPERX_CMD_GET_CHARGING:
-	case HYPERX_RESP_CHARGING:
-		hp_headset_parse_charging_event(drvdata, data);
-		break;
-
-	default:
-		break;
-	}
+	if (command == info->get_connected || command == info->connected_event)
+		hp_headset_parse_connected_event(drvdata, value);
+	else if (command == info->get_battery || command == info->battery_event)
+		hp_headset_parse_battery_event(drvdata, value);
+	else if (command == info->get_charging || command == info->charging_event)
+		hp_headset_parse_charging_event(drvdata, value);
 
 	return 0;
 }
@@ -436,7 +473,8 @@ static int hp_resume(struct hid_device *hdev)
 }
 
 static const struct hid_device_id hp_devices[] = {
-	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS),
+	  .driver_data = HYPERX_CLOUD_III_WIRELESS },
 	{}
 };
 MODULE_DEVICE_TABLE(hid, hp_devices);
-- 
2.56.1

