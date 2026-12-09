Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796831908;
	b=rLKxJ/dviiUejWHK9wyOzP6JuLOfIxBVZE7VJI1ShgBR+X4IcKmwSrdsrVmqtROCZlEE
	 yedOPJFcRsica0UbZDljkDCLpGwtdJueCdWNPPv4X7PvUSygxuwg9U/1SODYgAypcpLp7
	 6Z7egEuQm5dyaSsrIdeO0G9V2hOXCAnkG1ynra81uIScRYjL9u/2D3cCaV+36SckxP4kZ
	 WwxveFxcJ1zjZuT3f7YkkO+jI4fuq5Ylu2lxi9jAMGyD2/2Mufjgt1nPAN0ngCYs2L5NC
	 PW8bh2UBN5IuxNYzLq47wVdjKodxehUkzuCJKnX/5GGrhn910VSWa1yVNOS/g6HGk4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831908;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m5jj1O8r3xy6b/L3N+v9QGEYKCgTSUd7NExn4BHLvL4=;
	b=3cP0bTL2s5oPCX5ui50s0Nc5lVoEgFAZfjhilqF1lmSdPqFJy7NN/OaIaOQpYErO7EUG
	 mhsfQL13zm/AKkCCTiMxqTPSKmWDwnz0A1ng1NdqkgPsWg/cWnOfyLq8C3W9hFS21YR7H
	 K+bZ395uUNlwqCohZSDdOFdk/+zdQa/w2TP8hRdkT2unqpzYuLJmVTr5NPSXiNLYpPkhP
	 hIobSJAlYWdoQhGOSJL7HqTxpqGtMriUQrkpTpz+uj3P/TlIU/bbsLu5wITYNDxVv4/ta
	 PboYVNKZWS0k47PCJaU3+OkiRZ4flfd/tTVdf2Ssv+mgs8ckeKEA2KtF8mxVuTgOpNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a+v/B+Jd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5D7606A31D;
	Wed,  9 Dec 2026 15:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+v/B+Jd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796831907;
	b=HCoyFVnbip6IufBqLTooXp+u1VK7mdnmd/nG7ydb3rbO1EEyx0rA58eBhYkHkQMnIAdB
	 ToEI/LdAHClyTCeE5Bz8mZWaE8WMHJG40oN3B6TJ+r3e0uFanZMwRU/t4lzxv9dBUq5EW
	 eK2Hr8wIjx3HXBL6e58e3vNV8LJFarVu+J/Zy3Aal+0MpjxlpSxQ31SQoznJnQzUxuZm5
	 wfWkQK9rKuvbpMa07q7C/u+RVNTJR9s0eGLF113r314VY45TRb2Y7A736fQti3mbpE/Qa
	 WWKX1hh/qWfDlJSuDVfld182UYrozxx4KExsOxbhLsNXWk9r7QaRN3kUp3jwsRZcEqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831907;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m5jj1O8r3xy6b/L3N+v9QGEYKCgTSUd7NExn4BHLvL4=;
	b=Z8yxsVeqGGH/tp1QR6KyZ9FV0B/a+evFQPTTdFlWaRgw0NgSA+oMVjhdqDHIZGzvk/50
	 zVw0zX70P4X2gXEI07T6uxiLvAOcCx3QrjYp/zonwplRrp0ebSqvVplZjwh9WbfUWzNAj
	 fVaM/fIftz+ITkCrdG2um7I2Ytcjt822WJJMbu7wMDkF5NHRfgOSV/HwsKXXrCJvAP8Sy
	 E14+qvgQoVpakEaMn1NSXG8PRpbvfIipX+AHUgHp79Q1iuw7bATLI5R5vU0Jib7UYg84p
	 Va4A7IyvBgxDPtgX9LliKVtv2EWnmX0pGc2i5PDZkm0THPwmPms6KhfwrIW++f+tdZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1C781F00936;
	Wed,  9 Dec 2026 15:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831907;
	bh=m5jj1O8r3xy6b/L3N+v9QGEYKCgTSUd7NExn4BHLvL4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a+v/B+JdZh95CmHwQ0PQn1OOQ+AXA0fUnSzdWCpy5n+G2h7fwTyn9M82OEI290xKt
	 gJBWcGZJUjySsqu/LrFogNMzVEg7nj1SC6diySjlAXJ/wVT3EifR61nzmP3/dbKI6E
	 HJRBKAPN+LC/dSHvbgS98+l4r169rn+aokF8uXz0G4Bor+1t1+a3KtwDpVsIiHWThG
	 vjWW5bh/fg6ju/ktqL0HSugF889irMA/4MZh0BZxTfN9ha3Vx95VaBDOClL4W3vJdv
	 JTAhO/4ykso5pyOze0X88iyPshM7jY95JENvhxuyiizCw9XXEONlRpo9/lkSOQBCj+
	 NDrZcv2zCaFCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5613F51A11;
	Wed,  9 Dec 2026 15:58:26 +0000 (UTC)
From: Ben Zweber via B4 Relay <devnull+codemunkie.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 09:58:26 -0600
Subject: [PATCH v2] HID: steelseries: Fix Arctis 7 (2018) receiver lockup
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
Message-Id: <20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WNSw6CMBQAr9K8Nc/QorRh5T0Mi9oPPCNi+grBE
 O5uwAO4nGQyswKHRIGhESukMBPT+IJGqEKA6+2rC0geGgGqVLVUpUGbXCbWqEppkLPNE2OkBSv
 njQxVbXQ8QyHgnUKk5Sjf2h/zdH8El/fcbvTEeUyfYz3L3ft/mSVKtFr76M1FV0Zfu8HS8+TGA
 dpt275h6rxN0AAAAA==
X-Change-ID: 20261208-arctis7-2018-status-fix-3cd81e3687f4
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, 
 =?utf-8?q?Erik_H=C3=A5kansson?= <erikhakan@gmail.com>, 
 stable@vger.kernel.org, Ben Zweber <codemunkie@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796831906; l=5984;
 i=codemunkie@gmail.com; s=20261208; h=from:subject:message-id;
 bh=CDFA9gx6W047Z9qkXbyPQaSqoA6tuJIk9LhvpJevBDA=;
 b=gNNYMuURtkGbx2IPUkyx3T2I0A3e8FwnrtrXGG7Z/hdoRwEkTuYBRcZ18ij6SIAKqJrP1tWfU
 HnyH1LIfliGDMa6vLIA3aFqNaZUNLMKOGoZHeBLh7OFLeapEd5fcsKw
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

The connection and battery requests are also sent back to back, so the
receiver often relabels the connection reply as a battery reply and
the driver reports 3% battery.

Send the connection request, wait for its reply, and request the
battery level only when the headset is linked.

Commit e0d28119a909 ("HID: steelseries: Add support for Arctis Pro
Wireless") handles a similar problem by waiting a fixed 100 ms between
the two requests. A fixed delay is not enough here: whether the battery
request may be sent at all depends on the content of the connection
reply, so the driver has to wait for that reply.

The bug was found and this fix written with an AI coding assistant
(Claude Code, Claude Opus 5.5).

Fixes: 7e749a797282 ("HID: steelseries: Add support for Arctis 7 (2018)")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Zweber <codemunkie@gmail.com>
---
Tested on v7.3.6 with an Arctis 7 receiver (1038:12ad, bcdDevice 1.19):
plug-in and headset power cycles no longer break the receiver, and the
3% readings are gone. Applies to hid/for-next.
---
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
 drivers/hid/hid-steelseries-arctis.c | 50 +++++++++++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steelseries-arctis.c
index aa51234278..e44e410573 100644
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
@@ -102,14 +106,48 @@ static int steelseries_arctis_1_request_status(struct hid_device *hdev)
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
+	bool connected;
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
-	if (ret)
+	if (!ret && !wait_for_completion_timeout(&sd->status_reply, timeout))
+		ret = -ETIMEDOUT;
+
+	spin_lock_irqsave(&sd->lock, flags);
+	if (sd->removed)
+		ret = -ENODEV;
+	else if (ret == -ETIMEDOUT && !sd->status_awaiting_reply)
+		ret = 0;	/* The reply came right after the timeout. */
+	sd->status_awaiting_reply = false;
+	connected = sd->headset_connected;
+	spin_unlock_irqrestore(&sd->lock, flags);
+
+	if (ret == -ETIMEDOUT)
+		hid_dbg(hdev, "No reply to connection status request\n");
+	if (ret || !connected)
 		return ret;
 
 	return steelseries_send_output_report(hdev, battery, sizeof(battery));
@@ -195,6 +233,10 @@ static void steelseries_arctis_7_2018_parse_status(struct steelseries_device *sd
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
@@ -570,6 +612,7 @@ static int steelseries_arctis_probe(struct hid_device *hdev,
 		sd->hdev = hdev;
 		sd->info = info;
 		spin_lock_init(&sd->lock);
+		init_completion(&sd->status_reply);
 		INIT_DELAYED_WORK(&sd->status_work, steelseries_status_timer_work_handler);
 
 		ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT);
@@ -660,6 +703,11 @@ static void steelseries_arctis_remove(struct hid_device *hdev)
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
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 20261208-arctis7-2018-status-fix-3cd81e3687f4

Best regards,
--  
Ben Zweber <codemunkie@gmail.com>


