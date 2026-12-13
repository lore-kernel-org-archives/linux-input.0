Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148296;
	b=PnyaB1VzyMcLclxzOq3npD1pml5rNjBO1gW9a7UPsZlUa1B3A58qwJyvMafrybKpI8q2
	 JSOHrDmlT6HCv4/I40NDN0ED9TigIwNQUtjPu8pSE2Zdz4A5orAfmb1JD1V9qSnGW9pF2
	 A49sSERp6qq1p4+1k0YzegHmRbPb4vxTfQdBaWnN5uEvPImZ4IGWPkvd9NSXR+OSIVfg5
	 VfeC+z1Tzjb5vAvQ/DHXldiPgUGOZqv5J+8+id5iKktnsc1ug2/oc3jBygdiXpuvif0GT
	 4uk+1k9/As+xy6n5oZkfkuXL+tj4q71VK4j0XOQcZ1zEBWdiFHCuxebGfrBn62RhboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148296;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
	b=gSPzOx8PXpls5l9C6808/g4PoCXZZRKIvS+2SJnHPMR3xjyFtVo2yLaDXL6KPWFcae0K
	 9akFsp4i5CyQWdTk5JOoGvJwMuwD3kSIlE352oaku1/3P7E4IrEzRX/7OUGRq98vTSvkH
	 6fJf1lNEBTH2KNy5N7ec3r3XOp3JhgEGKaDkHChEOiFBKJnx2J5KxKhirK2jmaeWYsBV0
	 2ZdkTrOlkWEt5Qp6wcRP/7wYEKqe4EHC1WBkqihJTOgnHElCWrOa2znIJNATUPntMJW0H
	 mL2Jo7H7QrlKu5kcth53qj1brMDyFVaCw1nDQuHFdp9wivjJO1AA5tssjhdGrfS1k1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=dy4zrdhT;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438A1606A33C
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438A1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=dy4zrdhT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148289; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
 b=dy4zrdhTPPPGd2qDdQTiYyjh+I/h2LVQ20v6KOXanZEodgai1nqjSwF+yTMhdRA+cvvOG
 HZGju9Q2X+zNbOjR5/MCtfQgijoznX+S6k+WboAUtVg80mFFHXnxWWUMhg+28faIelNKvb6
 BvSESKFR3MfJeZoo9iQHmmDYNxNjnymVy6GdcrcMG3Ap+a0lU70/xkeaKHzYRwgrayNwKpw
 LcZDKVmA3xfnS8F58C69jnqLGgGKIMk9iPRpF9m3xFyLeYGfKsVsLuWfQd1zXgquxwOdmiH
 06h0Md/I6o398cfZr0Huo3h84KXGu8AdWvmqPnb+J28p+OdbVYFq+wJmPejQ==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMf-4o5NDgrr47U-mG51;
	Sun, 13 Dec 2026 07:51:25 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 1/3] HID: hp: Use hdev->id for battery power supply name
Date: Sun, 13 Dec 2026 04:51:13 -0300
Message-ID: <20261213075115.553207-2-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213075115.553207-1-sofia@schn.dev>
References: <20261213075115.553207-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540seezrCX_l_
X-smtpcorp-track: dPWEifxX5PO9.doUmrQgNUGfC.ReGtBgicQH6

The HyperX Cloud III Wireless dongle reports a hardcoded all-zero
serial number ("0000000000000000") in hdev->uniq. Using hdev->uniq in
the power supply name would cause a sysfs filename collision (-EEXIST)
if more than one dongle were connected at the same time.

Use hdev->id instead, which is guaranteed to be unique per hid_device.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Assisted-by: LLM
Signed-off-by: Sofia Schneider <sofia@schn.dev>
---
 drivers/hid/hid-hp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 723e4bbf9f29..70ab2cc341b4 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -286,9 +286,8 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	drvdata->battery_desc.num_properties = ARRAY_SIZE(hp_headset_battery_props);
 	drvdata->battery_desc.get_property = hp_headset_battery_get_property;
 	drvdata->battery_desc.name = devm_kasprintf(&hdev->dev, GFP_KERNEL,
-						    "hp_headset_battery_%s",
-						    strlen(hdev->uniq) ?
-						    hdev->uniq : dev_name(&hdev->dev));
+						    "hp_headset_battery_%d",
+						    hdev->id);
 	if (!drvdata->battery_desc.name)
 		return -ENOMEM;
 
-- 
2.56.1

