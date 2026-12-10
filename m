Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933849;
	b=4lpz50TkucDfL2N/yBzUxhizyTffUNoiRgFOCErvdrTluduCZn7dVnV4PbSE3aDgR+fX
	 senIntl3tYY4O1fCVW4R/N1cqu71fFykaPK4erzc/51aegITlqcvQ6w88/66YeCThED37
	 wHGryuFrjqEr5j2DUTR0BgjLlHayxsAHXBJ7xu01W5vMe6pH6Zfov49j6L8OucuMlgvRU
	 8/eXrjG1bTs8l3/kvaR8K6TILu8e7dfX2utrctAPiPDc2guNxv/dEb5U1KDbjmF1KtSJE
	 NkvtE8/+6ZVH65OBer8iQGAb2kMrdPkns96e4bbORNTidT2HoG+f00IUr+4OHYIZfYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2Lk7ekg0WFuN6sQWQwGqTxFvoBm8o8FA4Jab/HbPBQo=;
	b=2vAAXN/tKwa+9E3MpOqRr5gz2BspoqE7GeaPdbIf3mYqTQYwUaZIP/zu2sLtSt3dRb7R
	 0ZHleRmQrSJcetJ0mp5cCRHYG4rsIvfdj4U9NH96lGgHAU2rKUOL/vggdwQu4pK7RX1+z
	 Ut1HYEjBlW4xFCu4HIGlCtXNWCeUtZS3PQRpZP3gO73TIOnMt1a1CLFMCuMLlOEiMDsLd
	 qmHZQg/x3gCgzoAa51TFQVIRkKbR9oBr98SzvoLkUjwuCmIB4F57s4+I07ArT/w2YANfy
	 pr3FawXgDvfkOspQXGHLw5TNLotlIOiuLTW3uGM2AEFetRf93ATAgu8anIw/PnzOlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8xoj7mG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF3C606A68A;
	Thu, 10 Dec 2026 20:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8xoj7mG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C041F00A06;
	Thu, 10 Dec 2026 20:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933849;
	bh=2Lk7ekg0WFuN6sQWQwGqTxFvoBm8o8FA4Jab/HbPBQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e8xoj7mGYa9Wm3L09FFQyq0jWIOC0TrPlH7Sf0yG1KofQ2esBxxfsKyGhMcuWPrZ3
	 HzP66+DfHnobk8REOsoe12cZv1cX4OTu8tDbvCV49YwL5nS0snvQQ4cm022+MSwdxK
	 ND0VHR9tdE8clmpg6sKyv0e4ChFL14dLBry0g32h7VULmMpMhQkDLVMnKdQp9w5AU4
	 u9Orgrkk83XwoNALPfl7CMr8aLWv63mNBggJOcDjGGG9w+uT/LjJvWHZBUB50lHcRF
	 09Y+Pqmu9M8iolvJ4GdICEKWVzmnBbJ2vHwa+EC8nN+6uM5DtEqtFwiXfJaq+QoTGd
	 YvykaGlijdC5w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Vojtech Pavlik <vojtech@suse.cz>,
	Michael Haboustak <mike-@cinci.rr.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 01/10] HID: core: Protect hid->inputs traversal in hid_check_keys_pressed()
Date: Thu, 10 Dec 2026 20:16:12 +0000
Message-ID: <20261210201714.3623433-2-lee@kernel.org>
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

hid_check_keys_pressed() is invoked from USB HID interrupt URB
completion in softirq context without holding hid->driver_input_lock.
During driver unbind or device removal, hid_device_remove() holds
hid->driver_input_lock and calls hid_hw_stop() -> hid_disconnect() ->
hidinput_disconnect(), which unlinks and frees hid_input entries from
hid->inputs before hid->claimed clears HID_CLAIMED_INPUT and before the
low-level transport stops interrupt URBs when another user such as
hidraw keeps the device open, leading to a use-after-free.

Guard hid_check_keys_pressed() with down_trylock() on
hid->driver_input_lock, matching __hid_input_report().

Fixes: c4c259bcc27c ("HID: consolidate connect and disconnect into core code")
Closes: https://sashiko.dev/#/bug/linux-bf47a448-239f-4b68-ac24-60b8b6baf724
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/hid/hid-core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index ceff3c80d996..32b3c11a7ce6 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -3221,18 +3221,26 @@ EXPORT_SYMBOL_GPL(hid_unregister_driver);
 int hid_check_keys_pressed(struct hid_device *hid)
 {
 	struct hid_input *hidinput;
+	int ret = 0;
 	int i;
 
+	if (down_trylock(&hid->driver_input_lock))
+		return 0;
+
 	if (!(hid->claimed & HID_CLAIMED_INPUT))
-		return 0;
+		goto out;
 
 	list_for_each_entry(hidinput, &hid->inputs, list) {
 		for (i = 0; i < BITS_TO_LONGS(KEY_MAX); i++)
-			if (hidinput->input->key[i])
-				return 1;
+			if (hidinput->input->key[i]) {
+				ret = 1;
+				goto out;
+			}
 	}
 
-	return 0;
+out:
+	up(&hid->driver_input_lock);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(hid_check_keys_pressed);
 
-- 
2.56.1.987.g2ec0ab4260-goog

