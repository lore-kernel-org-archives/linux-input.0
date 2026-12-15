Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363364;
	b=R1O8sW91QDo/vw5YlDz4ZTrQuvFFbgvnXJhlxrQObKuPavasQhZyjffLy3hnduH29Kj4
	 POd1myXf3UprfMUUKY2Ecj16S7iWNpduv7C0HeHdtQ33AN/IhHclvnkze/zo+MwZ8VxCO
	 77xarDhULoV9d69Yr6e1/GqDVOuFJi0qEMU0mBdA+hkpTKYlwnx/yd/4sl5aFseIMRnlG
	 A/UL8Ky6B7u+nj+UXrbGQnXSBUI3lIAhH8oxpoAC2G8F2F/ohkVGZN0Bg36dbQtkVdALD
	 5p4QtB1KxO8CYRfVjZixDyveyeBdbqUypiPXof5wGXEyk7FY5/nxDYvu53kZcZBgTHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363364;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
	b=DfkaVM+T2Ay+dqTyEb4QAKNwJU3qedeeTNWApHRkYH8+LsuZURoZP3fZuKJMq01irbyj
	 b52d5cqoSCocHkGbPIh3M/AqJAIsrkmrogltO5+BtktYrygJ+rnhkjEY092ebBeFmLOkJ
	 R7S3yCOl7YrlRDdxHXpD6BSlaXcWXQlPaj2Z+cvphPKwlD5TXYO8FSstoRawBUpRScaKr
	 xX/js8XtIJfP2H0Th9HyMnhjupVW1oN1yDk61M98pTJm70sa/xl/i22aXthZV6TFuFf8V
	 gC6953Cugc9hV8r7iicf852hwGCSVIkPtpqWXYRZuigMkV5bLxETPzyJDUVKzsfYawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=jsyp1BCi;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6890F606A31F
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 19:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6890F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=jsyp1BCi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797363357; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
 b=jsyp1BCigOIB05O+FFConsvXZAxR981LQoF0nDEchLVr9Oeb5MO3wqP0leABmq+Q2wwTL
 wYtXO1W/zOSyVygKbVHeO5dVpHGJlh/tNDPPSPDF0Qa6Z08xZZ5oj1XGaOc7zXL5whaYyjW
 9EH34zUbHn0X9i7TK18GDvu14JGtxuAIoEx3C1ATxpDAuqxnubeU/1xQoXjNR+IeSDWMHoL
 al90diP6CnJZxF9GHYyyi3jK1M7UCac6dLF/MgNiEgWuhIC1bHc7QGCnr4FQyTiV4e/Uojf
 75fEeP0fvxeSks9vEOTU8CvsMvA7/l5NDw+RXW+HGhUIxnZ9KRmJkhxe8lhw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xdYJW-4o5NDgrvgcK-eiB2;
	Tue, 15 Dec 2026 19:35:55 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v2 1/3] HID: hp: Use hdev->id for battery power supply name
Date: Tue, 15 Dec 2026 16:35:44 -0300
Message-ID: <20261215193546.134076-2-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193546.134076-1-sofia@schn.dev>
References: <20261215193546.134076-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540shbydajoa4
X-smtpcorp-track: pDJx2GCl6OI9.qOtNSzgnfK1k.wZH9UA5PW_y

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

