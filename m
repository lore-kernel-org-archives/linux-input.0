Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236474;
	b=g7FxXUHZPjC/NZWbrd7n6RX5A/IPEaqh8Y3mEFfRM6iXxja7GtKsRLmD/G5LFEEHtuo/
	 4SYuqqGN0sY0geyfwAfGQgsvff/JnmGaV2RjePs28dbXEs0gOcZYk3IatPPvlDcA/RLsx
	 L8polG1fyExdcNqJH2zhxT8XCSD0kiwrpSszVSrsduJi51TMDcGzbVtD3pnpC5mzcVBMf
	 TS38siwNMbBEjoP8PpEUJrmyWMNkdZm7dWu5ym56nNZElhb0H870WsCgqGyktSbqgDgL7
	 d+PnlIjJZCHf3GHY2AN0NGqdIZRs9i7n3fWRQKp936Zq8BEiIh9MjAvb6zAeBcSHAMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236474;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=3AYKKQ3tZ1oga8N31lK0NTPbPAaf5gIZdZRK72HQhxM=;
	b=r6XxztOEyL+TJTLiRZPZ37+9C4XFUFF+XTDirp9jbOfa18q0yp6FwAf6jQTjDTu6SAjE
	 /Vu48ea71sQg01KmvtfFVO9bWmsNfnemRUrjML+d9belsMCfchkO8alBEbJWJt+nBQR/P
	 PoGNP6wWF3JRckXx89seIH/GOwEXDATNIRx7xNU+a39AgY+ZpGeAkr0pKMbiwvhdYS00C
	 n+X5VyU5IkyToYJde2v/0WW6H9sYznKlzyHzHs1Uh7I7FSvxuSMh1tdObn3hiMGx60i1g
	 wyQMB0+xKeOBZFY3LegOtL2nxfIfJO3YD+hSm81sfUJL7j+tb/lnsZfiJ2I0/RNjwFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=M9S5kfsJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57390606A685;
	Wed,  2 Dec 2026 18:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57390606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=M9S5kfsJ
ARC-Seal: i=1; a=rsa-sha256; t=1796236429; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Ha4uFsHNv2Zptk+Ho3GMXsnmn00i+NE9HOYyB5QJ71wNRXvTlN50nQlJUoaV+SWr39X7ZJXkp2co5R+gU6vGigVquDStRNT7ReEYTKA3s4shEdv3k88kjldIXm0f3F65VecL8EycG2E6+AFUXBpMIHODxjgK3mKnNmqZ3dFSPmo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236429; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=3AYKKQ3tZ1oga8N31lK0NTPbPAaf5gIZdZRK72HQhxM=; 
	b=BAqll6mi81l5elFAE5lpVLcYNyHcWJMcAoxCJZDLq9+rQYjFGWc3J4dsL/a0es1zTonFQU4dUtTvFBUptSSpkkeofWXTYqmcwpGQB0EiaOb+aOsNPp/76IF5ojxGsFaCCP9sC40uELNdI6lfb6RhXiYP99hVD78JxdlzCHNkUBI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=M9S5kfsJhkwal68vsroYbB95RJV2BONIMqwjdveMSdpJsa7N4mXCTYJCZuFbwI+rjxiRDsk2MXKOqifm8rMKY4YakZCbX2D+CnGIWEWimIp154PIXdhyLYos4SDc0eyDQu0CaLi06Co5ZHdfnmBgeGpefV7dHngw4rcW7Ld7XGZ0keT1uk6igL0LFQlWpn5dKY9aynOAVd3swrsLr6pa6DvZPs6f/JActdVAU7ff2+RCVZSIFsPMozSPW3KIPu+K7qEbUeHVt5tg2rK2uFan+5HmZDnh7gfTVYZCnBgpBr8weK1Ag0IyUIPLEuVktS41eTnyizJpod50x8q8Mjb5Qw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=3AYKKQ3tZ1oga8N31lK0NTPbPAaf5gIZdZRK72HQhxM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236427944908.6687437051667;
	Wed, 2 Dec 2026 10:33:47 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:17 +0800
Subject: [PATCH v6 01/13] HID: haptic: Get rid of input_ff_destroy() in
 error paths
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hid-haptic-kmod-v6-1-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

It's painful to have error paths after calling input_ff_create(),
because input_ff_destroy() frees too much things but does not restore
some other things. For example, every error path calling
input_ff_destroy() frees ff->private, while the others don't. This
divergence has caused quite a lot of trouble.

Additionally, the driver's get_device() bail-out path calls module_put()
right before hid_haptic_destroy() calling it again, causing refcount
underflow.

Since commit 2ae35f090d02 ("Input: destroy force-feedback device on
input unregistration"), the HID device is now guaranteed to have a
longer lifetime than the FF device, making get_device()/put_device()
unnecessary.

Due to the driver being unable to build as a module since commit
083a4f3f3cc7 ("HID: Kconfig: Fix build error from CONFIG_HID_HAPTIC"),
try_module_get()/module_put() is needless, too.

Remove the said calls, so that there is no error path after
input_ff_create(), eliminating the call to input_ff_destroy(). In this
manner, we don't need to restore dev->flush and dev->event either.

Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")
Cc: stable@vger.kernel.org
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://msgid.link/f44447354f28c295e79a025bbcab7a4e@gmail.com
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v4:
- Drop get_device()/put_device() and try_module_get()/module_put()
  completely, as they are needless now (thanks Dmitry Torokhov)
---
 drivers/hid/hid-haptic.c | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 9e50276c2dc5..c20c14bdb3e8 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -380,12 +380,8 @@ static int hid_haptic_erase(struct input_dev *dev, int effect_id)
 static void hid_haptic_destroy(struct ff_device *ff)
 {
 	struct hid_haptic_device *haptic = ff->private;
-	struct hid_device *hdev = haptic->hdev;
 	int r;
 
-	if (hdev)
-		put_device(&hdev->dev);
-
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
 
@@ -404,8 +400,6 @@ static void hid_haptic_destroy(struct ff_device *ff)
 
 	kfree(haptic->hid_usage_map);
 	haptic->hid_usage_map = NULL;
-
-	module_put(THIS_MODULE);
 }
 
 int hid_haptic_init(struct hid_device *hdev,
@@ -418,8 +412,6 @@ int hid_haptic_init(struct hid_device *hdev,
 		.hid_usage = HID_HP_WAVEFORMSTOP & HID_USAGE,
 	};
 	const char *prefix = "hid-haptic";
-	int (*flush)(struct input_dev *dev, struct file *file);
-	int (*event)(struct input_dev *dev, unsigned int type, unsigned int code, int value);
 
 	haptic->hdev = hdev;
 	haptic->max_waveform_id = max(2u, haptic->max_waveform_id);
@@ -493,8 +485,6 @@ int hid_haptic_init(struct hid_device *hdev,
 
 	input_set_capability(dev, EV_FF, FF_HAPTIC);
 
-	flush = dev->flush;
-	event = dev->event;
 	ret = input_ff_create(dev, FF_MAX_EFFECTS);
 	if (ret) {
 		dev_err(&hdev->dev, "Failed to create ff device.\n");
@@ -507,23 +497,8 @@ int hid_haptic_init(struct hid_device *hdev,
 	ff->playback = hid_haptic_playback;
 	ff->erase = hid_haptic_erase;
 	ff->destroy = hid_haptic_destroy;
-	if (!try_module_get(THIS_MODULE)) {
-		dev_err(&hdev->dev, "Failed to increase module count.\n");
-		goto input_free;
-	}
-	if (!get_device(&hdev->dev)) {
-		dev_err(&hdev->dev, "Failed to get hdev device.\n");
-		module_put(THIS_MODULE);
-		goto input_free;
-	}
 	return 0;
 
-input_free:
-	input_ff_destroy(dev);
-	/* Restore dev flush and event */
-	dev->flush = flush;
-	dev->event = event;
-	return ret;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;

-- 
2.55.0

