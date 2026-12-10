Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925870;
	b=g40SUBRSNli2Kn4VxfMVAmLV9+G/xIHpxnKe1s7n2v8hgtWLUCfYA/1tPKR5atX3VAFk
	 6JnQ+GVq7D7rPR32qo/ZYjCeO1epYA/uDE3YgbIKzNa8csvgFkA2z9R4wdTHLdkb0y7YE
	 lhlEbvANOQ0UB68c039dEd2FnyhkyAi1/raUN/zF4Hgyn1dJTkATgbvXF3NI4P6y5wd6J
	 +noDzfQ6Ob0ImoO3/sV0wt6LaWdqwiMFxbxlXCxEhsD0YeFLDViXfMwK+lCFbow4Wvpsu
	 XEDHeenSWsaJp1kXiAhHNM78j1h6qDKc3tVJhGAJo0ur2w8mKz/ZWI8gKUEBtue8REw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925870;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=2cT/n8KnJhZ6wnULYgtRyocKdgUk5Db+sVud/iih5ag=;
	b=j5V84OYDisxC07d0yyLtNcnl04uQ1MNEKuhQpVDiSSXzNdzMTYYg9xWGUUAs+4HuxIDd
	 OHXLz7d5r/JwYFB4XKjA3ecsijmWH5iY/Ri5AR6U35+fanHnoj+NkLiXTGEhCxb+jmMNQ
	 RikLgz1SPn1J7rsw7iVa0uPnwJgePe/r26KZTfBQh9BJ+pt4BbbRx+xKNQ6bKNos29pJE
	 htXEq4habNQANG1rAxndYf2JvuJO/yp2/Q5gQp0m5Uh+rEYk93o5O+1TRyR+Z89OSr2wJ
	 ePUWKqtSuzrZDnm8ChN7Y9FY0CDErs4pHZYKvO/VG6zsUNAXSBBESlE2vgGwS1tD5aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qkmNfCKf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8FC606A31D;
	Thu, 10 Dec 2026 18:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qkmNfCKf
ARC-Seal: i=1; a=rsa-sha256; t=1796925832; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jwJzja276dQZznqdvjXBObqil4910mUAFFuKNKtU5I8Ff7uNX19KQC2Cq0xhdJAwfJE6Bf+4b4OY+9u/Bw7XziAvvVorTLpevrCb+SaqV3Xu3Uxv6eWpoWjMTpgRLDBVqiUHKxhOxBBMNWAFBHkat8vaKyErdKJfidQ0gYt3L/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925832; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2cT/n8KnJhZ6wnULYgtRyocKdgUk5Db+sVud/iih5ag=; 
	b=l7BbK0cKS1gu8vytVJGcIKVfcJJStVU2/GKwO9FS1pi7cuuKUR6F6ECx5k/fsOajnJLUDP30XmQs5HL4fDJYDzbSmf++DfXKR0djy/nR0CnmlFo1WUh+d94rNpgKGr+ugdoMxnhq7tlLyUGfkIb4NQl3dftXk9736s/SHeuoDb0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=qkmNfCKfj4QrD7f+cd2GLv07NsqlMjNknYJnuwVpaawca3DXLv4k5JCh8TKeFdKW0vGtDt8fH3z9x8X7Ot4jlQq2jrY8PTh/hCdIT+CSOmmb3zdICDnok6VW1cmVlebz9h1KtdkFUSLf01RTRe+NRwnGq4x+OitDIxvXrpmUaJ6hnXncEHdYXXP8ZOHYp6vWpkT89TV1JN7YNnCsuuZ5b6oMPRJX6YgIcqwH6TBPCbKnQYjThZWixsfICmXNA1xEtBjwXqtGND2M+56gzJLRniLUdQQrK+ltaV3eWeV6XosdB5EEhTtf67JOrVGilzK6xSzxx4bETdckCdbZk8VC4w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=2cT/n8KnJhZ6wnULYgtRyocKdgUk5Db+sVud/iih5ag=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925825774899.7267147090308;
	Thu, 10 Dec 2026 10:03:45 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:12 +0800
Subject: [PATCH v8 02/15] Input: ff-core - Do not overwrite existing event
 and flush handlers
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
Message-Id: <20261211-hid-haptic-kmod-v8-2-5cdd4ade6c42@rong.moe>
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

Currently, input_ff_create() unconditionally installs its default event
and flush handlers, clobbering the ones that the driver has set up
beforehand.

This matters for HID input devices, as hidinput_input_event() both
forwards EV_FF to input_ff_event() and translates EV_LED into output
reports, so replacing it with input_ff_event() silently drops EV_LED
events as well as the LED state replay done by input_dev_toggle().

Install the default handlers only when the device does not provide its
own, matching how the input core fills in the default getkeycode and
setkeycode handlers. This also restores EV_LED handling for every HID
force-feedback device, since their hidinput_input_event() handler is now
left in place.

uinput is the only in-tree user that explicitly restores its own
handlers, so move them before the call instead of overwriting them
afterwards.

Fixes: 509ca1a938360 ("Input: implement new force feedback interface")
Cc: stable@vger.kernel.org
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v8:
- New patch in the series to address Sashiko's concern
  - https://sashiko.dev/#/patchset/20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe?part=10
---
 drivers/input/ff-core.c     | 10 +++++++---
 drivers/input/misc/uinput.c | 17 +++++++++--------
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/input/ff-core.c b/drivers/input/ff-core.c
index 133b4622dc49..52a1986316e5 100644
--- a/drivers/input/ff-core.c
+++ b/drivers/input/ff-core.c
@@ -283,7 +283,9 @@ EXPORT_SYMBOL_GPL(input_ff_event);
  * @max_effects: maximum number of effects supported by the device
  *
  * This function allocates all necessary memory for a force feedback
- * portion of an input device and installs all default handlers.
+ * portion of an input device and installs the default event and flush
+ * handlers if the device did not provide its own, otherwise the
+ * device's own handlers must call the corresponding ff ones.
  * @dev->ffbit should be already set up before calling this function.
  * Once ff device is created you need to setup its upload, erase,
  * playback and other handlers before registering input device
@@ -314,8 +316,10 @@ int input_ff_create(struct input_dev *dev, unsigned int max_effects)
 	ff->max_effects = max_effects;
 	mutex_init(&ff->mutex);
 
-	dev->flush = input_ff_flush;
-	dev->event = input_ff_event;
+	if (!dev->flush)
+		dev->flush = input_ff_flush;
+	if (!dev->event)
+		dev->event = input_ff_event;
 	__set_bit(EV_FF, dev->evbit);
 
 	/* Copy "true" bits into ff device bitmap */
diff --git a/drivers/input/misc/uinput.c b/drivers/input/misc/uinput.c
index d32fa4b508fc..42e6e0752473 100644
--- a/drivers/input/misc/uinput.c
+++ b/drivers/input/misc/uinput.c
@@ -358,7 +358,16 @@ static int uinput_create_device(struct uinput_device *udev)
 		goto fail1;
 	}
 
+	dev->event = uinput_dev_event;
+
 	if (udev->ff_effects_max) {
+		/*
+		 * The standard input_ff_flush() implementation does
+		 * not quite work for uinput as we can't reasonably
+		 * handle FF requests during device teardown.
+		 */
+		dev->flush = uinput_dev_flush;
+
 		error = input_ff_create(dev, udev->ff_effects_max);
 		if (error)
 			goto fail1;
@@ -368,16 +377,8 @@ static int uinput_create_device(struct uinput_device *udev)
 		dev->ff->playback = uinput_dev_playback;
 		dev->ff->set_gain = uinput_dev_set_gain;
 		dev->ff->set_autocenter = uinput_dev_set_autocenter;
-		/*
-		 * The standard input_ff_flush() implementation does
-		 * not quite work for uinput as we can't reasonably
-		 * handle FF requests during device teardown.
-		 */
-		dev->flush = uinput_dev_flush;
 	}
 
-	dev->event = uinput_dev_event;
-
 	input_set_drvdata(udev->dev, udev);
 
 	error = input_register_device(udev->dev);

-- 
2.55.0

