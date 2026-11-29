Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974940;
	b=ttc9f4bhxw9ppO0xxdimUPyf1KmJRG2iKjDX6+JxbT5KBplWlzN0nzQtcOwDsVZSrT0x
	 p9ChjkOR2XlW0hCPEW+zP5hYBbkGxsBfnbPpxWE8fR/ZEZ7kUqdiKprZsaUc7kQ8ApZop
	 fX95P67x1U+BDkz2RScR1lLsdH3DzahXECQiOIaUGa2ZhUH1JBrSfvgaKXqPH6WQkpd2o
	 PGto1eN0MZH14v3U3NbqRFTWMG2GReAzUEQJmy2cH4C3xW3ny/b8YAy+3O0CamKiNwrns
	 6yNUCjoINcEQK5aDSsIrjaVh+l9lIyf84RF3jFX9UmulJt6BTvXiZlwi3c70glnPnMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974940;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=fExl3JJkF+lUNL6QeHThxh9TDZPT6NRXwq4tGOjUrxY=;
	b=mDCJPAAk7NgW+3swHGL+BKWNFYRKtuHRbD1TVR7/LOOJY9EMPKAdJa7RBl8ePAzZtTGp
	 I6KFF2Ev95ABsSDZydaumUaAplonPp3Cc2hxEUf+6+FSKpGVkLQThjanuD0EVsZHW2Ix6
	 kCbLlpWJtdogaZJfXiHNmG+9Nisd8rkcRQsCvjwQ3PbpDt741QYTp7uLxQmkpz2NJh/ye
	 X2/E7bxcKsOSRy0qifEHzKMFLmvuIhUcF6YavOFqJVmdbyxzdpbyvCy7Zlz/+sVkoBg2P
	 1H2vq7tVB8z0XmjRq7cLM+bpiAaQi2YgbciGBw7t2ObifXbgTZQTXrbSEjeFkb2UJsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=FxBXoFlS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F304606A31C;
	Sun, 29 Nov 2026 17:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F304606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=FxBXoFlS
ARC-Seal: i=1; a=rsa-sha256; t=1795974876; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bk9nhb6yV6nx1xzbkt/8z3zTu6MY2E0z9eAw4xiBwAYUeI45ZtW+76WgpZDzasY2QcNAPV5eGk9oKbzvZrJ4IO7e1Z/CIH3eJyTUk6m7vSRAQkeYipUxZY4QcKX01gV1T24EwHXirDmDXBBSYpw2CYie4hINVDOP4Vp7ZEnd1Q8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974876; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fExl3JJkF+lUNL6QeHThxh9TDZPT6NRXwq4tGOjUrxY=; 
	b=Wa+nqbimTG19Wo9Doq08Iz+d5W91DXW3kJi6qDPzHC809vdV54I4BIzHm9fJgYpGJ4EPbyJcRtoF19UWLBFcgM1i78PyivuXcDtCi7K/IEEOvdLsG53JZTJuY+Xg7SboyMj/618Sm9vrNwhvyaHF3CzAVCEVUVFEHhQPgg8oMyA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=FxBXoFlSYbqjMvexPbwMsU6fuJBKgqsQqEhvZ1TcoML1vojKMsA05qrLIhQTgzOe8rToZ75314Y3jAVlDo5ljsZ9KS+lubBGJrT/X+o678+Ew8Ufop10Czc98iqPSOfXQXV3PLLB9ddJlRXCAABL20jyenKCSkRxqB2ByQiQA66fxZXYGlRF0Kz+d4OMuY2StRjdqJnostn4w4yiICihXzAteF9vS0Y9rfCHY5I2eCZB4v6n4xk1JkrXrVMpCasQx3Gts9IFwpfXAG9lhTRkaFwtwPwAozKGdZ87g4Nuh6gcaSOYuTLiNuLUFqhAmBY6dnIVFtz22sL6nTCZLFK8HA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=fExl3JJkF+lUNL6QeHThxh9TDZPT6NRXwq4tGOjUrxY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179597487499328.457557226280528;
	Sun, 29 Nov 2026 09:54:34 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:28 +0800
Subject: [PATCH v5 04/13] HID: haptic: Postpone GET_REPORT to init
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
Message-Id: <20261130-hid-haptic-kmod-v5-4-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Currently, the driver calls GET_REPORT within the feature_mapping
callback. This is not optimal, as the driver works only if manual
trigger is also available and the if the device is a touchpad. It makes
no sense to initiate device IO if the device is not supported by the
driver.

Hence, postpone GET_REPORT to hid_haptic_init(), and parse default
trigger in parse_auto_trigger_field() where many fields are already
parsed there.

Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v5:
- Factor out a helper function
---
 drivers/hid/hid-haptic.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 06d1785a7d8c..2e9631fa2f69 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -22,13 +22,6 @@ void hid_haptic_feature_mapping(struct hid_device *hdev,
 				"HID_HP_AUTOTRIGGER out of range\n");
 			return;
 		}
-
-		hid_device_io_start(hdev);
-		hid_hw_request(hdev, field->report, HID_REQ_GET_REPORT);
-		hid_hw_wait(hdev);
-		hid_device_io_stop(hdev);
-		haptic->default_auto_trigger =
-			field->value[usage->usage_index];
 		haptic->auto_trigger_report = field->report;
 	} else if ((usage->hid & HID_USAGE_PAGE) == HID_UP_ORDINAL) {
 		usage_hid = usage->hid & HID_USAGE;
@@ -135,6 +128,9 @@ static void parse_auto_trigger_field(struct hid_haptic_device *haptic,
 			break;
 		case HID_UP_HAPTIC:
 			switch (field->usage[n].hid) {
+			case HID_HP_AUTOTRIGGER:
+				haptic->default_auto_trigger = field->value[n];
+				break;
 			case HID_HP_WAVEFORMVENDORID:
 				haptic->vendor_id = field->value[n];
 				break;
@@ -402,6 +398,16 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	haptic->hid_usage_map = NULL;
 }
 
+static void hid_haptic_get_reports(struct hid_device *hdev, struct hid_haptic_device *haptic)
+{
+	hid_device_io_start(hdev);
+
+	hid_hw_request(hdev, haptic->auto_trigger_report, HID_REQ_GET_REPORT);
+
+	hid_hw_wait(hdev);
+	hid_device_io_stop(hdev);
+}
+
 int hid_haptic_init(struct hid_device *hdev,
 		    struct hid_haptic_device *haptic,
 		    struct input_dev *dev)
@@ -438,6 +444,9 @@ int hid_haptic_init(struct hid_device *hdev,
 		HID_HP_WAVEFORMSTOP & HID_USAGE;
 
 	mutex_init(&haptic->auto_trigger_mutex);
+
+	hid_haptic_get_reports(hdev, haptic);
+
 	for (r = 0; r < haptic->auto_trigger_report->maxfield; r++)
 		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]);
 

-- 
2.55.0

