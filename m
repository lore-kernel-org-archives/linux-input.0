Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925881;
	b=TdOxQa61Ayf6obkIrxgSMfB64OJFPKXfCsuvYwYfDL4fyevGp77ThQMXa+V8ngJzdgmL
	 cBgO4Kox7yjEt7tm6MN0j8d2o1HtG0LUJh07t46Zk7xt8s1Lg+MYO83WWbPjBmweaof2q
	 OOa2akesIbbUWumX51D28aNKdaAVdIggMQimTES2VgatKF/WFZdcljtypCgQK1L9MHmL/
	 BMfv6WKP98FvanOxUJqVVI+NGCQ0cyGsthdWXv28YSDYZbGDnqztcwNOnsNsiojdpVr+X
	 1gMeBFEg5XAbd/Y75uMEfbEFYW5nPumRrAnEuFiBsQ11VAdgl1s1t6Z7E4vibDX97/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925881;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=O/gXAoYc1Mr+Y3iDwLxFSbyn0/MEIKuppzpiJBzHjPE=;
	b=pW7HRCe5XViGjNRQZXO+7ty4vrg9A2t9GV4OHuCp8bQ6quKIzPHTYZHSm/IXpG6BAI43
	 svI1vGQAJI3b4xlf1uuiEGuxT1f/x4B5UyyZQZYmOLOe4JycBfue0+MlA04zlK5BoE4ej
	 gf4vAhpo1W0MtaUyvpdyScdv2uQBstWsaUVl7nAmXYagKcEF8JtIEz6Izp5yoG7lLZ2Vs
	 6YfSiD6oXgtcmpk/JVQsh3CgH6FwHt4ghvw42IQFSbvRDpxHdyLv4am3z+8T3QBZiAxDP
	 Z7GgZuo7haEN4JUfN8XlhrTR9DmxFWf4MopFDCzNnTRJ7zkM8HwBdrtpixgIPEpbEHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=lGdyCL0U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DAD606A68C;
	Thu, 10 Dec 2026 18:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65DAD606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=lGdyCL0U
ARC-Seal: i=1; a=rsa-sha256; t=1796925837; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MLgLoRCKuTM9esASy/mdkIqC6kC+BiKXtANiGgIqbdteOwsgdsff8loYZaPQPs5MUqptSMjPCADyY8l/tBVazKR6aMRmE1+urWHS2QqdoYEDuVAt3x0XLShc+Tkhg/gXOSnoSTcH8aBU1drDWmf6xRhj2uV8IpqjcaPeZeCIfYA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925837; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=O/gXAoYc1Mr+Y3iDwLxFSbyn0/MEIKuppzpiJBzHjPE=; 
	b=MVSDQugHIev4bXWT4cvxlqduxUO1+Is5WPNNpC/TPrJhYuGMvlW09ERKSrlqcKgOzjF4pkPze5jqUXwPWutrScB1Z75VXUN2WAqzaHKE+GEh5MCoTxk5gIakMNzicHOALb716r231W58rORAR6t2jAF8B+VdvEA/BfQr6ViC0Wo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=lGdyCL0UcV6bYhJZmz50l1hf6WeeymU34ci6SyHzplmGFFeCtz2m/Io2GUIxyQfWapASgvIa1wz3Lgaqo1KHAhSl+0dXasT5HRhKXU18QJQDpulcTvFHs0C+JDhDFchazhPwjcwfHtXq3rlb9wi91cXjQ9i7ra86tOI44XP7rK/B6i8hsn/ewVrv5tRu36+YuOjrlDiJQqR1kJ+rnWnBSRBALBz38Nhotc6Vnbx/SK1AYzRVyfrlgrXLqzw7ieyskpJM2W0fHgIgL532qyB5Ezvz+DMKgy6M8XArlOCspcBh3yqojyfSsZ1/PH1+sTAw6glozh1sn7Ij3s5kAYkY6Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=O/gXAoYc1Mr+Y3iDwLxFSbyn0/MEIKuppzpiJBzHjPE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17969258289441015.1593916059999;
	Thu, 10 Dec 2026 10:03:48 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:13 +0800
Subject: [PATCH v8 03/15] HID: haptic: Get rid of input_ff_destroy() in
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
Message-Id: <20261211-hid-haptic-kmod-v8-3-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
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

Since the HID device is now guaranteed to have a longer lifetime than
the FF device, get_device()/put_device() is no longer unnecessary. The
FF device is also destroyed while the HID module is still pinned, so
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
Changes in v8:
- Rephrase commit message (thanks Sashiko)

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

