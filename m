Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933900;
	b=wPn/53f3frdFvianKIjEJlZwbH2SdRI37hzRg6vDKyfMSTXc/KAL3ywKepl+E+6Em8wP
	 gwUY+cAj5Yi3owJ4kQy6VLWeNcDpnPNSB/EZ/rdB7pv2JlkC7p6ySNf1WPfh1nVPKYJ6O
	 XdYkUQxHVzZjViCGNu8R5U/jHmQdjndPpI8LUBJkub5MWdNSCSlY2rwBpIGmoOtCRS/8j
	 SCfaweiyrUIx16PBAmQS+lyx1nUDfyXgtyPonxeqzRhb2scCOmrzIoVi/tOhUTp1Of+9v
	 Hp35I3bjQn5Q7nagUKFWUNCV1CyNSkhrZA643mXKyCP4n4XKM/+bFf6Kh0ZC0d9LKGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XAt66j4shhb2TP7caPLvq8Tw2NztJ5bjMFdbSZCu6f8=;
	b=v6ViZsw45PaELp8ggqzAgu0TgCqLZd7/Gka3M0Ze8uSvArfCBLHfyyyGjNuGYa4VtqfJ
	 SX9L19Knekqg0yjnqJVamzklprcg1qPQYPgBjLhUlX3GtptxjPOjpvdhu8itLam5h2gs4
	 pOYQ72uAIb4HXNH5xobeDcpWkScPPkeaJ1wFCc5BuPZXGXiqKzMqmli+XsKfbtcPE37bu
	 3nAgZCECtoWN0GdM0NRDJChjXLMzQS7jtBllMesWN86LBj6Jl2OfwhCN73TDsJe5GNMrR
	 o/9WBD6Th04f/iL3yt7XAxyKXiP41mPEktrOtj8sUHxvWD7Mm+QT/EFQxTB5B7+PJlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mabtdUDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93444606A31A;
	Thu, 10 Dec 2026 20:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mabtdUDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2801F0092B;
	Thu, 10 Dec 2026 20:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933900;
	bh=XAt66j4shhb2TP7caPLvq8Tw2NztJ5bjMFdbSZCu6f8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mabtdUDXokIf3Feh9p1kNDsX7hBe6NtIEM7wiVBDy0C86V8c+nSCTHO0C5iU+ZsvL
	 V/EL5XQTSd324mAyopSma6J5G7qY5w2V97K2iy7ypKUx2TxBsM9SHaqf1otOUBaouG
	 CqxFZ8dBEGEWjhm05LGllzrVcfWVKSobC/3LLDKxdxXjzo6D0p3aoXlYgS4LM39U49
	 HCUKiKOv48XfMpORqloNOWhaGhsa7gVM+lGZ7JA9It6L0y/hJtPGgXCdysBNdu0k2v
	 KSKlUBHD0IMQASqHlmKecXdiUI6s3bSTLaMbgxnL4XgQHfPEMoYcrKerQPu3GCyuRR
	 4du3n0MxnvlGg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 08/10] HID: wacom: Stop HID hardware before releasing resources on mode change
Date: Thu, 10 Dec 2026 20:16:19 +0000
Message-ID: <20261210201714.3623433-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201714.3623433-1-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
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

wacom_mode_change_work() runs asynchronously on the system workqueue
without holding driver_input_lock and calls wacom_release_resources()
before hid_hw_stop() on both the pen and touch interfaces.  Because
wacom_release_resources() releases the devres group containing
pen_fifo, input devices, and shared tablet state while USB URBs and HID
transport remain active, a concurrent wacom_raw_event() triggers a
use-after-free.

Call hid_hw_stop() before wacom_release_resources() for both interfaces
to match the teardown order in wacom_remove().

Fixes: 4082da80f46a ("HID: wacom: generic: add mode change touch key")
Closes: https://sashiko.dev/#/bug/linux-e62a8e78-c17f-491a-849b-0690087100f2
Cc: stable@vger.kernel.org
Reviewed-by: Ping Cheng <ping.cheng@wacom.com>
Tested-by: Ping Cheng <ping.cheng@wacom.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/hid/wacom_sys.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
index 2e3ce9b63d7a..5bacd016c686 100644
--- a/drivers/hid/wacom_sys.c
+++ b/drivers/hid/wacom_sys.c
@@ -2890,16 +2890,16 @@ static void wacom_mode_change_work(struct work_struct *work)
 
 	if (pen) {
 		wacom1 = hid_get_drvdata(pen);
-		wacom_release_resources(wacom1);
 		hid_hw_stop(wacom1->hdev);
+		wacom_release_resources(wacom1);
 		wacom1->wacom_wac.has_mode_change = true;
 		wacom1->wacom_wac.is_direct_mode = is_direct;
 	}
 
 	if (touch) {
 		wacom2 = hid_get_drvdata(touch);
-		wacom_release_resources(wacom2);
 		hid_hw_stop(wacom2->hdev);
+		wacom_release_resources(wacom2);
 		wacom2->wacom_wac.has_mode_change = true;
 		wacom2->wacom_wac.is_direct_mode = is_direct;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

