Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544686;
	b=sm/3uenL1LH0Wi9OmXanS929VP5B/B3T7B61Hw9I1tJ1ZOZN0w7VNfXaPKZBeTO4UALU
	 N9DZjjHYmIoh+4VbWZLSr/G2X1m26zaNqwZpdf8K8Ns32ZYebS8tOdGHcxh6fliqL3o0i
	 ityxr6mwQ1JItEnaoDiDLZrtgOFGqtirLisc1ZYofVyPUTlcBGPpMkrKHilrG0KyWlg4o
	 WR550ZgF3U2tIBEQoyPfQgrKMQ9P/++aLvD3Hw6CyjTmxMSSWMLre5lxHiyk/79uX95Bg
	 GD+988D/2sQAE1xqxXa1VfUT0FtDqWdB7n7Dq1QNznXpJGXZc70pPGOSc1tiQYYbo7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
	b=uJ4u2FK+ueTr6awkmHg6RLtskvozmEpO2fNGS9FqIt12vOJ/OTsNQzoK5A8HZWb08afx
	 KdscQcsbsxI9mii6pylcE6ij5osVsZ2IElmdrFu7zuyv07fk44MGC7Od5vwKV3NJaFbc7
	 YQFrupymACtsn53mStkjjADboYED0hbkcVy0Be1zKPcIQBsHjlIqka5eE/PrbudMcTrI9
	 cK7cv4MSfc942V48zOC25klJ9nB36vjeXQkpTyGKIs8zMws6AM7F2q3OiHEnVbgKGkMSm
	 Yfhs59vVr4ZLmeiIDYR54lUsm2kQw4lrooc45rUFcwQNaCro4hVUjmX3xSOhOsRVMFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Dp6dRqhI;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6213A606A336
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6213A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Dp6dRqhI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797544682; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
 b=Dp6dRqhIg55X0d/mQUYr+LhED0IDLfX2qhvDaA2/qiQk9ROETw3QxAFKr4e1puaU5/FqQ
 9h/GBYhZlBBYPmvTNwLIrUlBzRSSC5GqKcCX7vdGjuCD3D7EPG3n6M9btCI06T9BEVJTXQG
 NbWwQF2wPJaf9iYJfy/9Gw3aFHJ81OndFDYLl48uRMaYeVVA/3ykesZQO+zJ7Fz+yLlb2Lt
 APpYwdxhN382r7HxZh4ZL+saweDOBl9yfb2uD/2K2Ma9ujLbH0f3vPyF//0+rinTDp9g0PZ
 YK+rUybYK7N1xTTQoTiBvVKxwwQ8u/egT7T/13XCa6f9WPR5bXfP9If7NgDA==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xeJU6-FnQW0hPymoy-Kplr;
	Thu, 17 Dec 2026 21:57:59 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v3 1/3] HID: hp: Use hdev->id for battery power supply name
Date: Thu, 17 Dec 2026 18:57:50 -0300
Message-ID: <20261217215752.707057-2-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217215752.707057-1-sofia@schn.dev>
References: <20261217215752.707057-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sSObLEDwju
X-smtpcorp-track: EvVsv-kZ4x7y.4cRUIJmsUSmp.m5o_Iwb8qrv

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

