Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549195;
	b=sgELL3MoUdEAo/Rxk5xATkjyrbh0oB7qZ3RwUSdSNHb3TcRc2uVRrtH0sCaJP3misJnJ
	 fYXUL+gd5L2RcfCI/JpKl1JF+XJw+Q2As9ukPbeQkuxYOHsS3D+mRrNX2IqlvlRcUAaAp
	 wIQQlLTlQ+HkIwZjrNmOaRObWxnTF3gl4X1G19DQ0oXcZWezqgUpPI10sV73I4qYfjdPE
	 UINsmqi8e5WCxiu1jdLDm9WTBlq61AoIwHSnBYCanhtQtNik3/0vX6fASlM8Lm1Vcuspu
	 PC75kvgjH4c7xLWurHDbw0vZDHJB0uA4K6ULyoYer01iuzVm3x+SwcCfBCT+MnsuGMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549195;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YJJzYZG0weO2L4Mas5C7nRpaRlK3r+GjYiboRAOk4rs=;
	b=KO+wIp91SY4OH+qpzrjcNpDQZhcyzHsNT5HhfC0fKmAgCCTtuLgRGzsrTO0+p5+48qrc
	 E4OX2dbMOxym9Ni2UGjIPjPAEFT3PvbOj8bVHPp2rUhRex73lj0XingOSf3xMrwlzF++x
	 3Lfznbin9H5ktlHM781MVTlvtaU3bliIctQaVQ4+o++e0ePG+D5vsp8nkrakpZ6NbWcus
	 M9llepllpcpG8MPJdvk7nCdjkyuD+KTjY2odCMr6I9c6NbDOm19xjuoNTKV4ASKnOWXx5
	 6zABQz8f/PiffkEIYTzeJA8fZ1+FMUw/XJ+UE27kP8zuLUJeSYnQfpqRIY86amOIO9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIXtCrhR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06237606A685
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 12:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIXtCrhR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549194;
	b=r5PkyFe/XCH8VwnMJHjyPtkrUFWh4qafOeYrQd9zh4ZthNO/rn3JWCkaKPKbZ92E8B2j
	 H7gsi+xdqb63gt3NCdW2QTIIdf+hYdOKw1rMjnAgNIec2uEEjCow4Wxku4ec6keuzsyJW
	 59VrQfjSuhD4Yjxq8ztTBAFEZU7LbYOBQn+mFYbni2iDq2BfjVo9NodDGpCfZ5V26Ih+d
	 rq7qAIFzzFQx5pm2H5RS98n4UGhZJ1Zh6jnrRnl7QqpPIBv06dpbrTU4bLdaMbiyjgw4A
	 HqIjXshHgT2SYmKOnRepXew4YDDMZ2wLPjLxPJCV79l2gHtuC3GvNEvLfiYyhvn26ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YJJzYZG0weO2L4Mas5C7nRpaRlK3r+GjYiboRAOk4rs=;
	b=cjPVvXfPXnEl12Rd1p9aKCoxEsUTm7EySCopxBZ+94a1a3hbLVAoQnTjwkqdqKSfaMqb
	 ddNneDDpu324J58e4KPP3sAf0kVl6Bw3gMEkPqiiHygZpqofmeUqstLYzXjhXcPIWC44x
	 3iBDE0bL1FREtmy4dn6Q9oFmF7LE1ItUSsk3ix+7JGBdad0J1MLiLN8yErEUHODngJWUs
	 ukeDXmrrF5z6Bw1iUeERa9q2nx76YhnI79Pt6sX5S0dQag6YkfQ61jvGiMQhAC6tstSWE
	 aZiDJwLV8LT6NtqQjfbY4ORFm2YHs9hNlhAWe93bF1FC9+LLMoP6VAGiCPLW0jingPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 453BD1F000DE;
	Tue, 29 Dec 2026 12:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549194;
	bh=YJJzYZG0weO2L4Mas5C7nRpaRlK3r+GjYiboRAOk4rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DIXtCrhRcXL/+3jlaA/zewb4QUKjuoOEghnKPi7hX14ClDEUix1r+paZTUiBpF1kz
	 T1kLiRtyH6xuidjzpSRjJhzZO2KJVtRy6EqeE8rcDTlh0MtL/xO8fW2J5BCCPXCeq4
	 bEuJi+Lx7XrVr9r+vpOY6m8YSB/DE6U1N210rsB19bQKTNMbyCwZ86zM0Zd2TAONWG
	 CEoLEFPrY3O/b17hGkjVpkbA/yYLLe6qkvHgu71VRUJU1JhOE70e2qBi/UZYkVPQWf
	 A6UxxzbRTD/a68psyAAG1bjGxwnLH+Ryd3Sd+lIFT00tGxBNQvfWS5ho4fpu5bg8/S
	 gfvndWBoWuCHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C96BC586A9;
	Tue, 29 Dec 2026 12:59:53 +0000 (UTC)
From: Nomophobia via B4 Relay <devnull+contact.nomoworx.com@kernel.org>
Date: Tue, 29 Dec 2026 14:59:54 +0200
Subject: [PATCH v2 2/2] HID: logitech-headset: report full status for
 battery state 0x03
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-logitech-g325-v2-2-789a06b9137f@nomoworx.com>
References: <20261229-logitech-g325-v2-0-789a06b9137f@nomoworx.com>
In-Reply-To: <20261229-logitech-g325-v2-0-789a06b9137f@nomoworx.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>, 
 =?utf-8?q?M=C3=A9ven_Car?= <meven@kde.org>, Michael Neys <michael@neys.be>, 
 linux-input@vger.kernel.org, Nomophobia <contact@nomoworx.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549192; l=3657;
 i=contact@nomoworx.com; s=20261226; h=from:subject:message-id;
 bh=HmjqGJAR0H215WQj6ldLfTV9ygVwgLg8si5y8KJ5FWc=;
 b=8viL/47stpvlrvbJnnxbD1pRXvXAPDY0aNfhWcEL9b4Pb3hFkFF19KwU4+xS4MCRu7mE8KV8t
 yJg9PgJ+AxfDy/xkiRILLlkuuBX2tPPfRDm1WwmLrj5O1yLQ/RE6TE/
X-Developer-Key: i=contact@nomoworx.com; a=ed25519;
 pk=hQvTQc7WNSrJe3vY0txgvhr+orcqicepfVlWPN4L5S4=
X-Endpoint-Received: by B4 Relay for contact@nomoworx.com/20261226 with
 auth_id=1999
X-Original-From: Nomophobia <contact@nomoworx.com>
Reply-To: contact@nomoworx.com
Content-Transfer-Encoding: 7bit

From: Nomophobia <contact@nomoworx.com>

When connected to USB power at 100% charge, the Logitech G325 LIGHTSPEED
reports battery state 0x03 instead of 0x02 (charging):

  50 23 0b 00 03 10 00 06 00 07 0a 64 64 03

Map state 0x03 to POWER_SUPPLY_STATUS_FULL instead of falling back to
POWER_SUPPLY_STATUS_DISCHARGING. This applies to all headsets handled by
the driver (including PRO X 2 and PRO X3 if their firmware emits 0x03),
while leaving 0x00 (discharging) and 0x02 (charging) unchanged.

Assisted-by: Antigravity:Gemini
Signed-off-by: Nomophobia <contact@nomoworx.com>
---
 drivers/hid/hid-logitech-headset.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitech-headset.c
index 6a52108b2..d9b93f829 100644
--- a/drivers/hid/hid-logitech-headset.c
+++ b/drivers/hid/hid-logitech-headset.c
@@ -39,6 +39,7 @@
 #define LOGI_HEADSET_BATTERY_LEVEL	10
 #define LOGI_HEADSET_BATTERY_STATE	12
 #define LOGI_HEADSET_STATE_CHARGING	0x02
+#define LOGI_HEADSET_STATE_FULL		0x03
 
 /*
  * A power frame carries zero here when the headset was switched off, and
@@ -112,8 +113,8 @@ struct logi_headset {
 	struct delayed_work poll;
 	spinlock_t lock;	/* guards the values below */
 	int capacity;
-	bool charging;
-	bool present;		/* capacity and charging hold a reading from the headset */
+	int status;
+	bool present;		/* capacity and status hold a reading from the headset */
 	bool wake_queued;	/* a power-on event moved the next request forward */
 	bool removing;		/* power events no longer queue a request */
 };
@@ -142,12 +143,8 @@ static int logi_headset_get_property(struct power_supply *psy,
 		val->intval = headset->present;
 		break;
 	case POWER_SUPPLY_PROP_STATUS:
-		if (!headset->present)
-			val->intval = POWER_SUPPLY_STATUS_UNKNOWN;
-		else if (headset->charging)
-			val->intval = POWER_SUPPLY_STATUS_CHARGING;
-		else
-			val->intval = POWER_SUPPLY_STATUS_DISCHARGING;
+		val->intval = headset->present ? headset->status :
+			      POWER_SUPPLY_STATUS_UNKNOWN;
 		break;
 	case POWER_SUPPLY_PROP_CAPACITY:
 		if (headset->present)
@@ -226,6 +223,18 @@ static void logi_headset_poll(struct work_struct *work)
 	queue_delayed_work(system_dfl_wq, &headset->poll, LOGI_HEADSET_POLL_INTERVAL);
 }
 
+static int logi_headset_map_status(u8 state)
+{
+	switch (state) {
+	case LOGI_HEADSET_STATE_CHARGING:
+		return POWER_SUPPLY_STATUS_CHARGING;
+	case LOGI_HEADSET_STATE_FULL:
+		return POWER_SUPPLY_STATUS_FULL;
+	default:
+		return POWER_SUPPLY_STATUS_DISCHARGING;
+	}
+}
+
 static int logi_headset_raw_event(struct hid_device *hdev,
 				  struct hid_report *report, u8 *data, int size)
 {
@@ -247,9 +256,10 @@ static int logi_headset_raw_event(struct hid_device *hdev,
 	case LOGI_HEADSET_KIND_BATTERY:
 		if (data[LOGI_HEADSET_BATTERY_TAG] == model->battery_tag &&
 		    data[LOGI_HEADSET_BATTERY_LEVEL] <= 100) {
+			u8 state = data[LOGI_HEADSET_BATTERY_STATE];
+
 			headset->capacity = data[LOGI_HEADSET_BATTERY_LEVEL];
-			headset->charging = data[LOGI_HEADSET_BATTERY_STATE] ==
-					    LOGI_HEADSET_STATE_CHARGING;
+			headset->status = logi_headset_map_status(state);
 			headset->present = true;
 			changed = true;
 		}
@@ -301,6 +311,7 @@ static int logi_headset_probe(struct hid_device *hdev,
 
 	headset->hdev = hdev;
 	headset->model = &logi_headset_models[id->driver_data];
+	headset->status = POWER_SUPPLY_STATUS_UNKNOWN;
 	spin_lock_init(&headset->lock);
 	INIT_DELAYED_WORK(&headset->poll, logi_headset_poll);
 	hid_set_drvdata(hdev, headset);

-- 
2.98.0


