Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798556695;
	b=lDd2DSJCAXxWuoe5k1wXkyDek0YW1XgtsihK9xtGb2FlGPCiNq5vG2M34z+JfT01sbkT
	 +yaTL/ZyLcXTIgNYeDxkT2ti3k3pFv7w7Hsd/sjQF8P/PZMqcxgX6DZ7M1GxSLuPT2E56
	 wRc16GbkJxVWO+/ljENfGM2ewhTMVPQR6Iy1qmcJhnAgT59cb9hS1YqZVjTJtmLZQj0yn
	 mI3bT5vFxHLvS/UdJtH4T9yOnNsmLY1cF5IRhqnWlHMWlX1jwfLfDNPX/9l5V7V2D3fLb
	 W3nVVpV05ahvcKxeP03E8t0cvZ+0l2V2vy2x2TXAjI2I8AeWA73McfPxWDCbtpp7tvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556695;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/g7y7Q0wiBPZhzkFgjzmNWpLlaPjcTNy2r3lcetiFl4=;
	b=Tak/CLUYsuIBSHTSzAON8JSBCOJQGfw5TnBepjW/ds8SLXYkqrn3k7I66eBj07UDuhGA
	 hBN2S/R0rqAk3mm1ZW6YbThbqmavZ7c+Xn0l0Lk6uRs1PkcTpSwSBHrLwwmFJfSgT2O/v
	 TIaRNipzmiB2BmYl6zsDt1yCw+LJsgJ3g0MdznoFAk9Y5OIPGb5wyWuLsYLDdkfmorf1K
	 BuxOU6pbD0b96vTU/zvMbDlcCYtWLgGrgkiiMpXyXkOC9aiPO9eFh+X/O4QWHgA6Hw8UN
	 aX8/cnEmf3H+TkVNezfnAA2UQFlV9f7vgUwhO7TtfM2rCRSZufFZ9V3tfFOE0OJUMkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jecVG4hl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864F5606A31F;
	Tue, 29 Dec 2026 15:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jecVG4hl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798556695;
	b=r9g6SvlZLvyGZ+3CnDT6QCARj8tPVS44hg0YlP7mSoj1YG0Mlyq9hiv0klhTTSmPpwWO
	 yHzxuDB/ImTUfry6Qfy1OJazqtn/+ctoV5+95wz7a9bLEqbdhqRx7+/mxyaCkCOttQJpL
	 Z6y3KsQYOFyhbLaw3ZEPZYOOVrs7IQkUCQE6YoS8B4Dpj8DYStpyYlwXIbPn6QgHUarj6
	 JSAYunEwm+ay5LRFzBVfj1c5ERhTLYUNQtuX8Ms0Rsz92ek+vm07xZNXCEIOK+66bRPMB
	 /vWPt2v5EQCAFRQHZ2Kh3gPKFenf8kpdww878I5+yhUzr5hTzSP4sYthmEtaFrtz0VA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798556695;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/g7y7Q0wiBPZhzkFgjzmNWpLlaPjcTNy2r3lcetiFl4=;
	b=yM0TI1seTlhYgIyp3V6manNOiXUonnBYgRUPeT9z/w8Oj7yBM3utPktznAqZvfJ92n4t
	 WXThqFzfY56sE7WvDrjBWvwz04QxlFsTUGFZMz/U0GOt0hOi6l59PQFGt/f8qPjAvLiuU
	 DLRqg/gQSxfwgpnb9O9TMsVfl5IPa5MDnIk96eMkvTpwoJetWtiCDP7aurcCKpye71Shd
	 am5ph0nbZOqgJ5UmgUleWGm8ULcqwT7GkCmlCEFfztB7QBI++4UYEeQ+i2Z9A/GcuR6SY
	 KeiTsaCQgys++/1QG67rJZdpjc0IfI/dWpF39w0mMqymj/8M4Opufe5NqcQDLtoac1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4D2D1F000D9;
	Tue, 29 Dec 2026 15:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798556695;
	bh=/g7y7Q0wiBPZhzkFgjzmNWpLlaPjcTNy2r3lcetiFl4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jecVG4hlQk+IUdMMIw+ZS8yzu4pWCkRBD6lj+8/59s8oOpwAXd/zndn/BsSyYek2l
	 iXJ9GOE2gk4dI7qmq0Cgn2Y7Cf4KEHTSKBn41GrBkubolB3AXVkbaZ7fBMD4aOE5mg
	 SDTlXt5coHLnVkmBqaYzcg26ca0WQHzPxECYKMnS4z9P66q7Bsmk7rFyf6VF1Q6CKY
	 yD8oM9YwHmQBWgaXvP5H/pmj7ld2HUpSe5tpaaPdNgRsvUvF0YVmDjovMVkf8LvLWN
	 yNJOOzIobDqmwPlp7V+fjQpUrUBjKZWHinELWfHs8/XdwOgDXH3zKujQCyaUUS254X
	 2ftOx5nyYlkyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29D4F586F0;
	Tue, 29 Dec 2026 15:04:54 +0000 (UTC)
From: Ben Zweber via B4 Relay <devnull+codemunkie.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 09:04:54 -0600
Subject: [PATCH v3] HID: steelseries: Fix Arctis 7 (2018) receiver lockup
 on status poll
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
Message-Id: <20261229-arctis7-2018-status-fix-v3-1-2b56937c7fb5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNSwrCMBSF4a2EO+6VJtEmduQ+xEHMw15RK0kMl
 dK9S3TiRBweOHz/DMlH8gl6NkP0hRKNN+iZbBjYwdxOHslBz0C0ouOi1WiizZQUipZrTNnkR8J
 AE0rrNPey0yqsoWFwjz7Q9Jb3h89Oj+PZ21y5+hgo5TE+3+nC6+9/pXDkaJRywemNklrtTldDl
 5Udr1ArRXw729+OQI5byZ00G+OM6L6dZVleraHDaxgBAAA=
X-Change-ID: 20261208-arctis7-2018-status-fix-3cd81e3687f4
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, 
 =?utf-8?q?Erik_H=C3=A5kansson?= <erikhakan@gmail.com>, 
 Martin Oberleiter <martin.oberleiter@netixx.it>, stable@vger.kernel.org, 
 Ben Zweber <codemunkie@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798556693; l=7068;
 i=codemunkie@gmail.com; s=20261208; h=from:subject:message-id;
 bh=rpOrz6fp3gogxrMftDOnkkbRMYApqQCl+WgIzM7bGYo=;
 b=g9V3salbLR53wG5kgOOq6OZFK2XP8p+sN3xq3ehS/Ij7LQyD2BNrypH6UKwBv/3oTmihqnmXc
 66uteePPsYiB7VhoRSpTCQl54K+Va2lzxXtj7RlsBlZnzGWy6sGnl2J
X-Developer-Key: i=codemunkie@gmail.com; a=ed25519;
 pk=E/Y/0OzMx7oo+NKbQJqBiDzHIp0BbcL2SHGDumIET4U=
X-Endpoint-Received: by B4 Relay for codemunkie@gmail.com/20261208 with
 auth_id=1802
X-Original-From: Ben Zweber <codemunkie@gmail.com>
Reply-To: codemunkie@gmail.com
Content-Transfer-Encoding: 7bit

From: Ben Zweber <codemunkie@gmail.com>

Requesting the battery level while the headset is not linked to the
receiver breaks the receiver until it is replugged. Right after
plug-in, the hub disables the port:

  usb usb1-port9: disabled by hub (EMI?), re-enabling...

With the headset switched off, the interrupt endpoint starts failing
at the polling rate:

  usb 1-9: input irq status -75 received

Send the connection request, wait for its reply, and request the
battery level only when the headset is linked.

Commit 015ab257a664 ("HID: steelseries: space Arctis 7 status
requests") sleeps 10 ms between the two requests, so that the receiver
no longer relabels the connection reply as a battery reply (read as 3%
battery). A fixed delay is not enough for the lockup: whether the
battery request may be sent at all depends on the content of the
connection reply. Waiting for that reply also keeps the two requests
apart, so drop the sleep.

The bug was found and this fix written with an AI coding assistant
(Claude Code, Claude Opus 5.5).

Fixes: 7e749a797282 ("HID: steelseries: Add support for Arctis 7 (2018)")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Zweber <codemunkie@gmail.com>
---
Tested on v7.3.6 with an Arctis 7 receiver (1038:12ad, bcdDevice 1.19):
plug-in and headset power cycles no longer break the receiver, and the
3% readings are gone. For v3, a test build that reports the connection
request as timed out (while the receiver still answers it) no longer
sends the battery request afterwards; the v2 code did. Applies to
hid/for-next.

Martin, your patch from 3 December takes the same approach and came
first; I missed it before sending v1. This one also arms the reply wait
under sd->lock, which covers the race Sashiko raised on yours. I'm
happy for the maintainers to take either.
---
Changes in v3:
- Rebase onto hid/for-next, which now has commit 015ab257a664
  ("HID: steelseries: space Arctis 7 status requests"), and drop its
  10 ms sleep: waiting for the reply already keeps the requests apart
  (Erik).
- Keep a failed connection send apart from a missing reply, so a send
  error is never turned into success and the "No reply" debug message
  follows only a real timeout (Sashiko review).
- Link to v2: https://patch.msgid.link/20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com

Changes in v2:
- Arm and clear the reply wait under sd->lock, and complete only an
  awaited reply, so a late connection reply cannot race
  reinit_completion() (Sashiko review).
- Wake a waiting poll in remove() and check sd->removed around the
  wait, so teardown does not wait out the 500 ms timeout (Sashiko
  review).
- v1 was posted three times by mistake; this supersedes all copies.
- Link to v1: https://patch.msgid.link/20261208-arctis7-2018-status-fix-v1-1-a77dfd857387@gmail.com
---
 drivers/hid/hid-steelseries-arctis.c | 59 ++++++++++++++++++++++++++++++++----
 1 file changed, 53 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steelseries-arctis.c
index e1cf1b6951..67dd3c55f5 100644
--- a/drivers/hid/hid-steelseries-arctis.c
+++ b/drivers/hid/hid-steelseries-arctis.c
@@ -6,6 +6,7 @@
  *  Copyright (c) 2026 Sriman Achanta
  */
 
+#include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/hid.h>
@@ -40,6 +41,9 @@ struct steelseries_device {
 	const struct steelseries_device_info *info;
 
 	struct delayed_work status_work;
+	/* Guarded by lock; set while request_status waits on status_reply. */
+	bool status_awaiting_reply;
+	struct completion status_reply;
 
 	struct power_supply_desc battery_desc;
 	struct power_supply *battery;
@@ -102,21 +106,54 @@ static int steelseries_arctis_1_request_status(struct hid_device *hdev)
 	return steelseries_send_output_report(hdev, data, sizeof(data));
 }
 
+#define STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS	500
+
+/*
+ * A battery request while the headset is unlinked breaks the receiver until
+ * it is replugged, and overlapping requests get mixed-up replies.
+ */
 static int steelseries_arctis_7_2018_request_status(struct hid_device *hdev)
 {
+	struct steelseries_device *sd = hid_get_drvdata(hdev);
 	const u8 connection[] = { 0x06, 0x14 };
 	const u8 battery[] = { 0x06, 0x18 };
+	unsigned long timeout =
+		msecs_to_jiffies(STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS);
+	unsigned long flags;
+	bool removed, replied, connected;
 	int ret;
 
+	spin_lock_irqsave(&sd->lock, flags);
+	if (sd->removed) {
+		spin_unlock_irqrestore(&sd->lock, flags);
+		return -ENODEV;
+	}
+	reinit_completion(&sd->status_reply);
+	sd->status_awaiting_reply = true;
+	spin_unlock_irqrestore(&sd->lock, flags);
+
 	ret = steelseries_send_output_report(hdev, connection, sizeof(connection));
+	if (!ret)
+		wait_for_completion_timeout(&sd->status_reply, timeout);
+
+	/* A reply that lands just after the timeout still counts. */
+	spin_lock_irqsave(&sd->lock, flags);
+	removed = sd->removed;
+	replied = !sd->status_awaiting_reply;
+	sd->status_awaiting_reply = false;
+	connected = sd->headset_connected;
+	spin_unlock_irqrestore(&sd->lock, flags);
+
+	if (removed)
+		return -ENODEV;
 	if (ret)
 		return ret;
-
-	/*
-	 * Back-to-back requests may cause the device to return stale buffer
-	 * contents, resulting in incorrect battery reports.
-	 */
-	msleep(10);
+	if (!replied) {
+		hid_dbg(hdev, "No reply to connection status request\n");
+		return -ETIMEDOUT;
+	}
+	if (!connected)
+		return 0;
 
 	return steelseries_send_output_report(hdev, battery, sizeof(battery));
 }
@@ -201,6 +238,10 @@ static void steelseries_arctis_7_2018_parse_status(struct steelseries_device *sd
 	case 0x14:
 		/* 0x03 means that the headset is connected to the transmitter. */
 		sd->headset_connected = data[2] == 0x03;
+		if (sd->status_awaiting_reply) {
+			sd->status_awaiting_reply = false;
+			complete(&sd->status_reply);
+		}
 		break;
 	case 0x18:
 		if (!sd->headset_connected)
@@ -576,6 +617,7 @@ static int steelseries_arctis_probe(struct hid_device *hdev,
 		sd->hdev = hdev;
 		sd->info = info;
 		spin_lock_init(&sd->lock);
+		init_completion(&sd->status_reply);
 		INIT_DELAYED_WORK(&sd->status_work, steelseries_status_timer_work_handler);
 
 		ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT);
@@ -666,6 +708,11 @@ static void steelseries_arctis_remove(struct hid_device *hdev)
 	if (interface_num == sd->info->sync_interface) {
 		spin_lock_irqsave(&sd->lock, flags);
 		sd->removed = true;
+		/* raw_event now drops replies; do not leave a status poll waiting. */
+		if (sd->status_awaiting_reply) {
+			sd->status_awaiting_reply = false;
+			complete(&sd->status_reply);
+		}
 		battery = sd->battery;
 		sd->battery = NULL;
 		spin_unlock_irqrestore(&sd->lock, flags);

---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261208-arctis7-2018-status-fix-3cd81e3687f4

Best regards,
--  
Ben Zweber <codemunkie@gmail.com>


