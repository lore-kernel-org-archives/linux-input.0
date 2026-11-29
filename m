Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975169;
	b=3lu22C2035R9RguA5Gf4nvXPEQ5TSYPSCiyelg1hz6mgzWZQF+WtvEyRnuvWia46CToq
	 rvqOq4cuJ6lKx8X9IXuV+PUuPTIfKCrDlRaaoiabXGxHKRhHaauYEBacWsHExRlcOaZdt
	 5p3WNt6t45IrqEoyWZh/v9dHGOH2nVpFYoHDAL3MKdjEHRYeWJcxC2SrYGWtR4dz0lrrv
	 nGRVHH6ovZSA4rXxJrSGmM3p/AGUP6ZVMOHe5WUxnRIzQV/VCAPYe44fOjvvqZgyaHyJ3
	 xVqux5QPlIQWrJ15FUf4VuNQ6bVc8xgrdgJhUfg/G444eS7saeLcp6u4liPQINfww2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975169;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Id1ra84Ya8Mawfpg77whJ9k8C0oZnJrYLkU/24+6UvY=;
	b=ZBOU8hpsUrN1dSMk0Q9YNajezYLuFIpb9zRgp05mlofSzg2cnJdHs14HOiMueYnNJ/HT
	 WK4cdn/gS7OCFclF6kdbCGLtCOCIbF46K3P64eLZiENzmUsuoc2u2mtuLx89yeq5Mliuu
	 15KjSV7QQebVIJoPl9X9AjrCGxFkO5XQow7JTs87+PDzcOVOFAkcm/WpCmH9MffLhOUvv
	 VjhmiBlFi4L6Kro2lre/sIWF3H7jbSb5i+NKlP/B+wAmuIn6KZ6yAUiYV/w45IB9mjXux
	 7kocm4P3G4Zs5KVWoxIoLtF5p+8GmwSGb20HaiQVNVR3wrLvPzSQ9EyGjELonE5AmEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fiIHBb+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE9E606A687;
	Sun, 29 Nov 2026 17:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE9E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fiIHBb+j
ARC-Seal: i=1; a=rsa-sha256; t=1795974902; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=fnojzteP/eI6zCw2pvqfX0R531zXJvd+T/4HgO8CkNy4oErX8js9+oOhUivDMVeo4La0BvEvzoxHQC4U0EKuZs8Pl56oQjpwynI55Qkxoca5GG/3ila+zab8u7H+vGeDQ3oR75/d6WQDTTInA8lcgNvV/V55d7daeEDjiLsQo5k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974902; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Id1ra84Ya8Mawfpg77whJ9k8C0oZnJrYLkU/24+6UvY=; 
	b=D7i3iVuE1KzOf9yONudAW7JwPJEn0Lw01u5XyM3yqRJyYncy6kNMPU5UHrD8TU9oD/JHq89OK4jhIWOavUHgbC09ahy882Z7GvJfjQaiiIcMDn5vT48mPlrb5DcJypricWIlXFSCdGTa2PAuFv1gzJil6LbycMt8DbkCN/po99Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=fiIHBb+jQi8eZ3Du+Zs1UCl3XnO8IhOLr5ScocD95gJVkc+dpuPX4qRPLt5u+swuk7BYEtN/z0j5wCc00eC8XcDNReWiDWXrvEVtZSfkbxbudk3RBrap4rqoAxuL+vece1ymKvSDA4FaYAEC6z3CX3z4zPB1JQEN6PWJyUztFXlX68hPedk0XAbkj3CNoViUcNaEbitJBjfXmwVRKnPvdiWuKGngOo+hi3pgcBA/QDpClgIZ/QIMlNgN9b7Nyst4jIIjaeZEGpmToD+XowermPOnm3dpWvfpQ6PAt5FxUz7JwGmtvNthAqOemSa9o9wpBzO1WyejqYFNyWIkBiD+sg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Id1ra84Ya8Mawfpg77whJ9k8C0oZnJrYLkU/24+6UvY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974899661126.53400591581146;
	Sun, 29 Nov 2026 09:54:59 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:37 +0800
Subject: [PATCH v5 13/13] HID: haptic: Add quirk flag for Logitech MX
 Master 4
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
Message-Id: <20261130-hid-haptic-kmod-v5-13-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The Logitech MX Master 4 is a mouse with haptic feedback. Its report
descriptor mimics the example in [1], and thus declares Repeat Count and
Retrigger Period usages.

However, its retriggering functionality is completely broken. When
filling Repeat Count with a non-zero value, it simply ignores the report
and plays nothing.

Add HID_HAPTIC_QUIRK_NO_RETRIGGER for Logitech MX Master 4 to prevent
the said field from breaking the FF device.

Note that the Logitech Bolt receiver is also matched, as no other
Logitech device supports HID haptic.

Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/input-haptics-implementation-guide [1]
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index a8762799249c..9f2eb9caa9b6 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -15,8 +15,15 @@
 #include <linux/types.h>
 
 #include "hid-haptic.h"
+#include "hid-ids.h"
 
 static const struct hid_device_id hid_haptic_quirks[] = {
+	/* Logitech MX Master 4 over Logitech Bolt receiver */
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_BOLT_RECEIVER),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
+	/* Logitech MX Master 4 over Bluetooth */
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH, 0xb042),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
 	{ }
 };
 

-- 
2.55.0

