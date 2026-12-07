Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631832;
	b=1XA4zbMJMj5hf5TM6tQMETwqg6jMac/Q2j8vbfjFGXTKjoP2/qQneD2vU/l3Wt0SmftW
	 kssGeLOAJAXrxo/9xYxcLzSANJss0ffi1f0jaPDCSoxtoSRl9fKpXH4nm5df/sNstsKP9
	 bQdrTxwrd175byu/qPLt7mGdpDrQovuFQ9imRp8ucMUQVhbRbxd9bbldzy1I6leKIWBv4
	 ZzVf3+DWvCUUh9BGagjHwtYvExp0af4KubrKtP0709RpXNhc2CY8MJQAth6KOAHFiROyi
	 tEN4h0KmbE10ig2es3BZj9UZQnAE/8PR8pFLV6fvrHrW0chQ4BZ4A1r3ZDzSAhX92Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631832;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x0rQGjE5h6mWVPv8+n6ep6Gx+mYsvV86+wRqxp6RYms=;
	b=hnBUakj9ZnxAGpAYlqy4j33+pywulemEb96QJTzxyt4FgJHmWriimZXDcDfqdshb/IHF
	 QAu9Vvz9IL3n/m8iYG/waYpSlPAP796H/YQHiBAElz3UkkpNRnop0D35Lws9FBTpVHpnv
	 IEEhvepzkjn+I16J2YTXk8nRzbvcqtyxC4CZGuT0UOOlqJI8/OTia51NFmfXnCjXob79P
	 j7wY4LM5daBQCWc1l96TqXtgOOHJQ9eoXRvoF92qcxgicJRegnP0s1gPkzVV+qCoLPuVR
	 LkH0fPM01/Flofv9tu+FeJMcRMWfIXpJCHSNXk6iB84n/fnCUhp+NEPEu/2fYdt/csA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLYbvIWC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47F3606A32D;
	Mon,  7 Dec 2026 08:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLYbvIWC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796631832;
	b=sfZRWICV3RdZXD7JflU2u9bOQJTEmcUybhRx2FwvlsPCGoxHLd/BFLWJWkMe7XC3zY2j
	 mc3kqVAA752R9rWo14BhRDz3Z4IsHByBLU6Qn1rWZ0jLfFtmd++t45J7LrHOSaE9cPzkT
	 xrmCZ3EVALWUjPs9FmxmvoJUmTzsGZYJDA8dUNV0C++08/U8YRhzr4pUonDyYHXYJGfJ6
	 2tYNh692r6rTEthoPdcfcIXl1uHpOIEL6QmJ089i8kUbN/98Eed4F7mcxB0UMdlS5Bg2X
	 bVI+e/vB0JPmtFr+B8WkhsrsAno+uPSf3elKjmD4Za8wnXvPu+1FDlZTQs3HJQLvj7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796631832;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x0rQGjE5h6mWVPv8+n6ep6Gx+mYsvV86+wRqxp6RYms=;
	b=em6/C/ojFCe9QOdkjPzOxObzKMxOjBTsLgiaWeRLC5SuOgD45rSaPdZYmvvmu+PgPCYQ
	 KJwjk3zM1O+/z486tuLMQkrw4kg3pPTxgOeeYkF40R3D+zcLNcByqodsUw7ZqLoVsyLX/
	 eZt0kEFP94Ih6V+7QvHccq0Wnva0Q6wuv0LvOFlkqSazGuJzjVxzbueIWffddFeA7BRz6
	 +emf1Oujx6dx4ng8ms777mS4+qXun2IRawrwooJkF91ATW4U16OSPJ/swayy6QV0TSPd/
	 qgrrQQrkZdDy5Sb8SVGYXkXlGqixarjOBbWPHRgLgEUHcV2GzDi7y0Aqz6+vQjjfOgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0258B1F00A07;
	Mon,  7 Dec 2026 08:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631832;
	bh=x0rQGjE5h6mWVPv8+n6ep6Gx+mYsvV86+wRqxp6RYms=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=jLYbvIWCjiMOmV1u8g/Omr+IP5c9iRrAT2rvlis+nv8bYR0lOP57iVfXH42Zbfdre
	 ild/lpMlsJEY7P5wfth9dwZvKC2CSgx/3IFhbsZW1zWo9cWgzbjnQu0zMGiVIUtuVF
	 V0/pghqBVLLiEpNM5xdkiXgVHj0eRw25gKbq1UU1gBCpXZNFQ7QLjnFdYhthbgD+Vd
	 YBzeoXP+/KZtvfOXnZUBt0pr+iDDA+KtC9pqYxOtgTp+l3CORr6sciwkYcOiOUkFB0
	 A/WIg/uVYJTL9flVXrZR7zni7GnVoB17RZhIRVGaz7x3m9spJGym0ZKk69wyNbHg05
	 QAsdda2lHE8oQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85C9450BA8;
	Mon,  7 Dec 2026 08:23:51 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] HID: microsoft: disable ff_worker on device removal
Date: Mon, 07 Dec 2026 16:23:47 +0800
Message-ID: <20261207082347.529-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796631827; l=3113;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=YKaRalq30QO0h01WCs+aeMiZsBhlleHcepUHJQkkJ9w=;
 b=Oz/xwLvUJiuUvHQboTZzkgaSQdeH+uYZFsiieEA0fOZ8IdAKK/PqeLFXbHT71pMtXNpiPa3QX
 WLRvLRX7UVkDQsuw4p1BYXHxWuDLwrK+rSZm62u2awGKdHLrAdpZVKI
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

For Xbox One S and other MS_QUIRK_FF controllers, ms_play_effect()
schedules ms->ff_worker on system_wq to send XB1S force-feedback output
reports via hid_hw_output_report(), referencing ms->hdev and
ms->output_report_dmabuf (both managed by devres on hdev->dev).

However, ms_remove() only calls hid_hw_stop(hdev) and never cancels or
disables ms->ff_worker. Even worse, hid_hw_stop() unregisters the input
device, causing ff-memless (ml_ff_flush()) to invoke ms_play_effect()
to stop active rumble effects and re-schedule ms->ff_worker right during
teardown. Once ms_remove() returns, devres frees ms->output_report_dmabuf
and struct ms_data while ms->ff_worker may still be pending or running,
leading to a use-after-free in ms_ff_worker().

Initialize ms->hdev and ms->ff_worker unconditionally in ms_probe(),
and call disable_work_sync(&ms->ff_worker) in ms_remove() before
hid_hw_stop() (as well as on the hid_hw_start() failure path in
ms_probe()) so any in-flight worker finishes while the transport is
still live and subsequent ms_play_effect() calls during hid_hw_stop()
cannot re-queue it.

Tested in QEMU KVM with KASAN, LOCKDEP, and DEBUG_OBJECTS_WORK enabled
using a virtual Bluetooth Xbox One S controller (0005:045E:02FD) via
/dev/uhid: 15 cycles verifying UHID_OUTPUT FF report ID 3 delivery and
magnitudes, plus 15 cycles destroying the UHID device while FF_RUMBLE
effects and evdev handles are active, all passing with zero KASAN,
ODEBUG, or Lockdep warnings.

Fixes: 73c5b254c365 ("HID: microsoft: Add rumble support for Xbox One S controller")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/hid/hid-microsoft.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-microsoft.c b/drivers/hid/hid-microsoft.c
index 111111111111..222222222222 100644
--- a/drivers/hid/hid-microsoft.c
+++ b/drivers/hid/hid-microsoft.c
@@ -334,9 +334,6 @@ static int ms_input_configured(struct hid_device *hdev, struct hid_input *hidinp
 	if (!list_is_first(&hidinput->list, &hdev->inputs))
 		return 0;
 
-	ms->hdev = hdev;
-	INIT_WORK(&ms->ff_worker, ms_ff_worker);
-
 	ms->output_report_dmabuf = devm_kzalloc_obj(&hdev->dev,
 						    struct xb1s_ff_report);
 	if (ms->output_report_dmabuf == NULL)
@@ -357,6 +354,8 @@ static int ms_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		return -ENOMEM;
 
 	ms->quirks = quirks;
+	ms->hdev = hdev;
+	INIT_WORK(&ms->ff_worker, ms_ff_worker);
 
 	hid_set_drvdata(hdev, ms);
 
@@ -375,14 +374,19 @@ static int ms_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT | ((quirks & MS_HIDINPUT) ?
 				HID_CONNECT_HIDINPUT_FORCE : 0));
 	if (ret) {
+		disable_work_sync(&ms->ff_worker);
 		hid_err(hdev, "hw start failed\n");
 		return ret;
 	}
 
 	return 0;
 }
+
 static void ms_remove(struct hid_device *hdev)
 {
+	struct ms_data *ms = hid_get_drvdata(hdev);
+
+	disable_work_sync(&ms->ff_worker);
 	hid_hw_stop(hdev);
 }
 
-- 
2.43.0


