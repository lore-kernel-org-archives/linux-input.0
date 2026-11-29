Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975099;
	b=vuAaOHqnLiRAhLtwxp3wTXYNaABPf/9GPbTklq/v9Egy/DXXEaGiBbFvi7adiSVfL+dT
	 TxA91e1x5LcwjXh1XWO0DyyI8gK7d7HQYu0DlvsgIk7V8C9J/QxHzj+4IXA3nhAaPYxoM
	 lzo076OwlsUi/Bcpox/mBGU+k8EaimftN1rxAz7R4Tz3jhION2SU4etWO282E+JSLn2pz
	 nEizTEmqdVq61m4GamGMvpwH5SYK9jTk39+pG7MWnMGaaOf7qZOIPD+vvJRZFduFcqtJZ
	 86GLrEiit8CtQMOlMLLeJnUAnF4R+w1jYq85X/FCJbjPMWJ0NBsZdBpU3o5mGRnWWYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975099;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=/qBOXheema38zdVBYpOcRD14SBbbJLIdFUkbdBaoH5Y=;
	b=h6E/rlaOMurC+nE3ijKgQ8SMd0JoKdtUIkG2955ygeb034Jx59/PeVzEtVo4Tc46xcOE
	 SlT13+4MNKRDDjzF93+4UnMYARdoloArgMKpFPwJ1SaC3cbLpe+THyS2ZEXv8w9Wu1xZ8
	 IbPGsODZmRgbFyfFfWYTjXj49t+o1X39cwu9/qY0vvjrLENM5fjoBM7WrZYsSxt4PDSkz
	 JcDsAhDUYOGZuwangNMk7GTYuN0QDvoxorNtGCtcDdmt+WHieLlt6DdtNhphcNJL8Id0n
	 V1gSyoIzXgBwiiHy9U36D9jFsRw2EvuhIkc9fOyykPpf2P5cx6CKEjZWvg8+4Xl1fcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ccMUo9XD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C89606A330;
	Sun, 29 Nov 2026 17:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C89606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ccMUo9XD
ARC-Seal: i=1; a=rsa-sha256; t=1795974894; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=h4ldE1XvJ6hN8NAfCvGX+ZlPQG0Lo8m0FiQVipktbTJAHZ4JaoHbay4LA2QBqEqgI6rJlQulREPUYUNLxHaUtAWKIsAfDuKXP6trtbYD5/tO8RVWvHJRGk134/1NqsovmH0gp3nfge0Ot5gV4uadNJDDLYtpk6kTlBfeS0d/N8w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974894; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/qBOXheema38zdVBYpOcRD14SBbbJLIdFUkbdBaoH5Y=; 
	b=DTwx9RlS4GEi7LVyUd7ihRPYuGszY7hZlWoYuzxEiLyt4aHMVCvQARE9zWmCkCVNoKaSek/CqDBGPGaugdHa1xtuqg68g5LbWTEeR7aHGMN1fiQkGRqLyRBDGRu7eXCPmhKuGDfUJoAkA0ZLIwsX/8ZVA/Kn3sD1MCebHIekuFI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=ccMUo9XDL1gBySAh6g85r7vpATFzzMVi24/csgupeKuGtaP5PGysrlJ2qf+t1N18ssK0rXCgE320duKziNZbIMF63md8k1R3pmXbXqLTejppSqSBiIwzyVn50PvP2Q87CBosP2oKzfsf8X3tCvfW5kbx63PiR91xFvxpXYULm5y023WkcQiDwqKU4ZVAPKr7OiT4UtOjcbBsKVs6NT4fW0eV5WZBxlFV/EpHfhBEHhlNRKVfblqwkkB1KDhX+rboLw/vuJsEQPqn52fLgksNZDj8Zoh9sR+z9HJNKRrTG7sFCgLcN6bogDRpOCkJfk4fYC/IXM9FgRKtg8ifAyDTmQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=/qBOXheema38zdVBYpOcRD14SBbbJLIdFUkbdBaoH5Y=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974891965168.14268121359112;
	Sun, 29 Nov 2026 09:54:51 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:34 +0800
Subject: [PATCH v5 10/13] HID: haptic: Decouple from hid-multitouch and
 support other devices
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
Message-Id: <20261130-hid-haptic-kmod-v5-10-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Currently, hid-haptic only works on multitouch devices that have passed
the pressure unit check.

According to [1], a Simple Haptic Controller may be either a Collection
Application (CA) or a Collection Logical (CL):

A CA is a dedicated HID application, i.e., not associated with other HID
applications. Choose the first HID input device to attach the FF device,
as other FF drivers do. Haptic Mouse usually falls into this category as
long as it follows the example in [2].

A CL is contained within another HID application. The HID input device
handling the manual trigger report must be the one handling the
associated HID application. Haptic Touchpad and Stylus usually fall into
this category as long as they follow the examples in [2][3].

When HID_QUIRK_MULTI_INPUT is set, the quirky collection hierarchy makes
no sense anyway, so the first input device is chosen instead.

Fall back to the above strategy when hid-multitouch didn't choose an
input device due to pressure unit check failure or non-multitouch
device. In this case, hid-haptic works without the integration with
hid-multitouch.

With these, hid-plugin now becomes a generic plugin, so also add an info
message for device identification after haptic is connected.

Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline_0.pdf [1]
Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/input-haptics-implementation-guide [2]
Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/haptic-pen-implementation-guide [3]
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 53 ++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 84b35ec8365a..eab7bbaaf504 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -566,19 +566,55 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 					  struct hid_haptic_device *haptic, struct hid_input *hi)
 {
+	struct hid_report *report;
+
 	if (!haptic->waveform_list_report || !haptic->duration_list_report ||
 	    !haptic->manual_trigger_report)
 		return -ENOENT;
 
-	if (IS_ERR_OR_NULL(haptic->input_dev))
-		return PTR_ERR(haptic->input_dev) ?: -EXDEV;
-
 	/* Check the prerequisites only. */
 	if (!hi)
 		return 1;
 
-	if (haptic->input_dev == hi->input)
-		return 0;
+	/*
+	 * Honor the HID driver's choice.
+	 *
+	 * If the driver didn't choose an input device or failed its
+	 * prerequisites check, initialize the haptic device without the
+	 * integration with the driver.
+	 */
+	if (IS_ERR_OR_NULL(haptic->input_dev))
+		haptic->input_dev = NULL;
+	else
+		return haptic->input_dev != hi->input;
+
+	/*
+	 * A Simple Haptic Controller may be either a Collection Application
+	 * (CA) or a Collection Logical (CL):
+	 *
+	 * A CA is a dedicated HID application, i.e., not associated with other
+	 * HID applications. Choose the first HID input device to attach the FF
+	 * device, as other FF drivers do. Haptic Mouse usually falls into this
+	 * category.
+	 *
+	 * A CL is contained within another HID application. The HID input
+	 * device handling the manual trigger report must be the one handling
+	 * the associated HID application. Haptic Touchpad and Stylus usually
+	 * fall into this category.
+	 *
+	 * When HID_QUIRK_MULTI_INPUT is set, the quirky collection hierarchy
+	 * makes no sense anyway, so the first input device is chosen instead.
+	 */
+	if (haptic->manual_trigger_report->application == HID_HP_SIMPLECONTROLLER ||
+	    hdev->quirks & HID_QUIRK_MULTI_INPUT) {
+		if (list_is_first(&hi->list, &hdev->inputs))
+			return 0;
+	} else {
+		list_for_each_entry(report, &hi->reports, hidinput_list) {
+			if (report == haptic->manual_trigger_report)
+				return 0;
+		}
+	}
 
 	return 1; /* Waiting for the relevant input device. */
 }
@@ -586,17 +622,22 @@ static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 static int __hid_haptic_input_configured(struct hid_device *hdev,
 					 struct hid_haptic_device *haptic, struct hid_input *hi)
 {
+	bool driver_integration;
 	int ret;
 
 	ret = hid_haptic_check_prerequisites(hdev, haptic, hi);
 	if (ret)
 		return ret;
 
+	driver_integration = haptic->input_dev == hi->input;
+
 	ret = hid_haptic_init(hdev, haptic, hi->input);
 	if (ret)
 		return ret;
 
-	if (hi->application == HID_DG_TOUCHPAD)
+	hid_info(hdev, "Haptic connected to %s\n", hi->input->name);
+
+	if (driver_integration && hi->application == HID_DG_TOUCHPAD)
 		__set_bit(INPUT_PROP_PRESSUREPAD, hi->input->propbit);
 
 	return 0;

-- 
2.55.0

