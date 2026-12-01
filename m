Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796083618;
	b=L/hLk7MxA0T2coz8xtnjny353E66hdI25d4uQxEGaMUCRMHjVpAtFFGdJLFveUzN3Hk+
	 VKzY9r0GJR3h9JelE7bF6oO111H1OU3+SpsMONm0bk8WepQXoaRfEN+3P49Qpkh6+9xxD
	 1DxfYQD+w0jxmibs8/cJT6kHTfT0anQbeLA20zLepmbKmXTDU7zAxB+Cjc0Hc+jIg4EK4
	 ag99dsaI2zmqyjXywITUFFdI4/n+ohbp1SRgy3l0LgoqvUyOj66xU/798sWlwcmiDzDFc
	 5jj5795+vFXQVugi3rCLEts9vAYkQph3UiQ7xJP5d2qw5RYyG3VwUbvX8KOG73FYLCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083618;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jdwJMjaMtzB/pd2LwV1krrfDMmmz+/BiKqe8KxhQgLg=;
	b=nOl75NoqKTrtHgGl2AaBY+rQ4SzxRJyf0h7G3jL23BQHVr6pC4lIPd3fUX/Ar8Z69u7/
	 yiVqWESw09GK0ja0RuSRPCf9HB3j5GDPc0YMtdIN66XE5ZYlUXM37gUS4qWVkxFf4xtgC
	 TKE4918XdqqOa+yu00g6SIeXp7+hox/C7uJ0OjY5Ee1rvNb/DAyHiKtTXTkzhn9reKmV3
	 qYUnqdybuZQWAjU/sWithZ1qpa5tN1c37dPD3HJMrZBsHU6e17WRCHGuL6+IRfu79YRl6
	 wTPtBkoQ5Z1fNurEmiKEjyYgzMx4S+Lk+y1zCLLhRvW5ynRFTm9yEcez4m8ShQoP7tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBNcPZz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66200606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 00:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBNcPZz4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796083617;
	b=jkIucvMMuy/vwg2vNJQZ9Y+7mkSeYpN20TlhTuqtjuxPEX30D0uPNTN7uKkN6Hi7uX4t
	 Fpy70mOx7QqUbHv2zxYQ9XfdrC6w033LJfp07wYDGY94bh+7akZVensAVY+OtelLy/3Pl
	 mESGnKz+759f/xig1jmVBxxmDo62+kuYyGMt+0p2V+RDkwejtuJ8kHxnuTlZcqRvlmlA/
	 P6oPxL3j7yKUu31lKM6byt2p8ktgFwu6AgfIdccn5IVJKPUedbivZF874PxyLVgN92Z3c
	 ML2YoYXetx+FPRe0b1ZSJEiXZM0R+1odXinNx9Sb6wn4JQbX0LAsVyn1pGMw0UVV3ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796083617;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jdwJMjaMtzB/pd2LwV1krrfDMmmz+/BiKqe8KxhQgLg=;
	b=Mqv4uvVYpLCuuWldone6hs4jCzGowUsyoREisqVsl/duTiWgGpjHA1P+HGePE3rkxbv3
	 to9VOIJvSjjIScHtUsGI5ZPW8S5ZO1PGljj4SFgzVVh8418ZPdXNk58W7/IknBCOWYNBK
	 igHaqyvA3Dvy0pEaNFPOTe4DdacJVSvgE2oGUAmKMnh69VnHCCy3zlcDZ9rFGaXvAGiz4
	 L3UPjXVofhTOG/deWs0AIQ2pC0GKTbMTGWwqIXxVdeujy0N12ybkg/VGPW94QurbP8dKX
	 k98ysui+BvfxYFCPX5O6aeZdaf3ztXLbC/wR7t4ZUR04BCkpR3woJqeneJbztKj8N3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AB8B1F00893;
	Tue,  1 Dec 2026 00:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796083617;
	bh=jdwJMjaMtzB/pd2LwV1krrfDMmmz+/BiKqe8KxhQgLg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fBNcPZz4+92J70pBJy3TyfELuLPS1qE5quVvHjUKV03xSPDkZt2PxvNo896EOPJ2g
	 f/u8pBt2zMctsP2Gc4StJ/8/hls8LtjqM1ZMwem/EH1JWXrkvAAZmad/kVZZ5pM/bM
	 iyh+2zSJX7+Jhi4JXFSNs8RSkdrsZVL8aG1lUxCR/lz0VsZ8V2mLeQTLkPwMt6Z2mf
	 qJOxvN5W4HgAN7rYggfNf2xC4y65aCFRhnljhnaahd+9XMQS74cI1Flz+2dZoOJweS
	 DWNHDowktd205GMjAf+Li7dq6K9p8dBI4zeXIYldCOnnrcSGwZRLOyFVwNZDz0tMSa
	 1XLjufFRUfgow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA91A4873B;
	Tue,  1 Dec 2026 00:06:50 +0000 (UTC)
From: Sean Seymour via B4 Relay <devnull+sean.seanjseymour.com@kernel.org>
Date: Mon, 30 Nov 2026 16:06:51 -0800
Subject: [PATCH] HID: playstation: notify power supply core of battery
 changes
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
Message-Id: <20261130-playstation-battery-uevent-v1-1-717657f5ea2b@seanjseymour.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRvopLWoVxEXSfurIxJLZlosp
 Xc36vKDx1tJkQVKp2qljFlUXqmAdxX195BucDIUk699x9zUbnyGRS1Y6VwMZsiLmzAjmfP79oA
 jc4xNR2UwZlzl/ZufL3/rFB/o7XukbfsAYRuCBH4AAAA=
X-Change-ID: 20261130-playstation-battery-uevent-2548e911bb36
To: Roderick Colenbrander <roderick.colenbrander@sony.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, Sean Seymour <sean@seanjseymour.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083610; l=3344;
 i=sean@seanjseymour.com; s=20261130; h=from:subject:message-id;
 bh=pquaZTUSQVCr1r9M0IaiUipzDVIsre97wUxmd7MgbcU=;
 b=SjxDdS2krDAqIaiNVGC32OsY/M/QFiSLXvj2PKqUnW5uTobSvKEaBHgTS2G3Mo4xaGW0T0GZk
 a3YB6e6UhWGBkMgca/HTO2fAIpk5Gxz6xAJtI7JKo3nz1SffxmZ9708
X-Developer-Key: i=sean@seanjseymour.com; a=ed25519;
 pk=Zww8IpaE2XE0kOUb1f4zVy15BtbQXBafenxl6n8l7iE=
X-Endpoint-Received: by B4 Relay for sean@seanjseymour.com/20261130 with
 auth_id=1707
X-Original-From: Sean Seymour <sean@seanjseymour.com>
Reply-To: sean@seanjseymour.com
Content-Transfer-Encoding: 7bit

From: Sean Seymour <sean@seanjseymour.com>

The driver updates battery_status and battery_capacity from the input
report handler but never calls power_supply_changed(), so no uevent is
emitted when they change. Userspace such as UPower only notices on its
next poll, so plugging in or unplugging the charging cable of a
DualSense or DualShock 4 shows up in desktop environments late; up to
30 seconds in my testing with UPower's defaults.

Compare the new values with the cached ones under the lock and call
power_supply_changed() after dropping it when they differ.
power_supply_changed() does not sleep, so it can be called from the
raw_event path, as hid-logitech-hidpp already does. The capacity is
reported in 10% steps, so this does not generate frequent events.

The battery is always registered by the time reports are parsed: the
HID core does not deliver input reports to the driver until probe has
returned, and probe fails if the battery cannot be registered.

Tested with two DualSense controllers over Bluetooth, swapping a USB
charging cable between them: the uevent now arrives within a few
milliseconds of the status change. The DualShock 4 path is
compile-tested only.

The patch and this message were drafted with an AI coding assistant
(Claude) and reviewed, built and tested by me.

Signed-off-by: Sean Seymour <sean@seanjseymour.com>
---
 drivers/hid/hid-playstation.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-playstation.c b/drivers/hid/hid-playstation.c
index 24e448076..09c9728ce 100644
--- a/drivers/hid/hid-playstation.c
+++ b/drivers/hid/hid-playstation.c
@@ -707,6 +707,24 @@ static int ps_battery_get_property(struct power_supply *psy,
 	return ret;
 }
 
+/* Cache the new battery state and notify the power supply core on change. */
+static void ps_device_set_battery(struct ps_device *dev, u8 capacity, int status)
+{
+	bool changed = false;
+
+	scoped_guard(spinlock_irqsave, &dev->lock) {
+		if (dev->battery_capacity != capacity ||
+		    dev->battery_status != status) {
+			dev->battery_capacity = capacity;
+			dev->battery_status = status;
+			changed = true;
+		}
+	}
+
+	if (changed)
+		power_supply_changed(dev->battery);
+}
+
 static int ps_device_register_battery(struct ps_device *dev)
 {
 	struct power_supply *battery;
@@ -1639,10 +1657,7 @@ static int dualsense_parse_report(struct ps_device *ps_dev, struct hid_report *r
 		battery_status = POWER_SUPPLY_STATUS_UNKNOWN;
 	}
 
-	scoped_guard(spinlock_irqsave, &ps_dev->lock) {
-		ps_dev->battery_capacity = battery_capacity;
-		ps_dev->battery_status = battery_status;
-	}
+	ps_device_set_battery(ps_dev, battery_capacity, battery_status);
 
 	return 0;
 }
@@ -2589,10 +2604,7 @@ static int dualshock4_parse_report(struct ps_device *ps_dev, struct hid_report *
 		battery_status = POWER_SUPPLY_STATUS_DISCHARGING;
 	}
 
-	scoped_guard(spinlock_irqsave, &ps_dev->lock) {
-		ps_dev->battery_capacity = battery_capacity;
-		ps_dev->battery_status = battery_status;
-	}
+	ps_device_set_battery(ps_dev, battery_capacity, battery_status);
 
 	return 0;
 }

---
base-commit: bb9d297a5b045256691b68ddd3aedd25595f527f
change-id: 20261130-playstation-battery-uevent-2548e911bb36

Best regards,
--  
Sean Seymour <sean@seanjseymour.com>


