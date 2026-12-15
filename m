Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363368;
	b=g0AGlk6V/JsAjkltNOh2khnXl83L1lshk5f6htHAZKxhit0FMqog1y0PJU1T9kZTsWov
	 IDGRfBOtYQL+GeSH6RQmdPJM9wk8k3btc5y6b2jHCwNTLBUZL7aN3Nog7kauGwS/PC6NW
	 WLLf/GWGxu7rAzvacz0gDhv7pavhmLocqiWZipMjxDJB2udrTDf3rFHiLVCfc2SWIiL4B
	 AhnRDDPup5zYxLQcqh8MmSB4MB7s0Vxhf1iP6cywnImL0WRWzCU5qG02A8T3UNDoAsM2g
	 DuVsKS48xGq2kOpfCYjoxZmxUfKOce4lY2emiH8BHDaWiv8QkHM+JP6EJEI/0Sh7Bmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363368;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
	b=AGfA/COmRmQrhAwSt/YewfsimgWjxokzaBsgnAwKdF9ntCo0okAVDm7VRYoUCHa/IAeZ
	 C4HOc/KsUq4845ptCB9rV7scJ5FVJWLgupgqgAPfmha+jsclADY4vR4+SiVuLkNp901T8
	 6MhGnvR9DLnR71gcd4ZFCnm4p9fjUjNOsMstS62NIOYZNFNhMSgyqxbrS90woL7+oNFgS
	 e9+tJdzwFqI0dkY1VYWBrB1WLXXRCgZVNLOxSCLIIcSo0ak2JL5N9orhY9NucBGAwvcAI
	 wROjBzOq9wrEQFW0Sx5Htkmy6UHnoLgVlHIrCe8fL6n/cZdN7gVzhxDAu71y9jSp8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=XYc5H2ck;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80AD606A68E
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 19:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80AD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=XYc5H2ck
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797363367; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
 b=XYc5H2ckpLXofUkzgzLkcK4NIJhsVl93CNuOuIm8bWFkIOuwWjUp4w4E6Ax1SqkMK6Tov
 s6rG2yNQTxaTv1OLVIjL63SkxY8KsHr6AGNYuZwz97jUWVwBvksD7ffZYfCJW9/slKX7IdD
 mko+Ilc2EMxFnsGIdGYJbzjOIA+2jEN6l69NIbaF9aYQIKW7N7FbnB8NTtHmI7N1KkQupq6
 BUoZeguh11V0BnInxX2nMgTh1agZXN0drpAgEKPYL/jDpB3Mo2rlYYZNwV+CDO13iRb9Alt
 IyCyjQ4jVoylyA7Q4zRMLu5uQ7X8oirwI/OpTzgZlepinoY9ODs2XOWTehMg==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xdYJZ-4o5NDgrvgcK-e7yN;
	Tue, 15 Dec 2026 19:35:57 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v2 2/3] HID: hp: Ignore out-of-range battery level reports
Date: Tue, 15 Dec 2026 16:35:45 -0300
Message-ID: <20261215193546.134076-3-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sd2jgnMRXI
X-smtpcorp-track: utlk9i9XQxCo.IXNp9o7m_NJE.YcgpawMcxxF

Check that the reported battery level is within 0..100 before updating
battery_level and notifying power_supply.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Assisted-by: LLM
Signed-off-by: Sofia Schneider <sofia@schn.dev>
---
 drivers/hid/hid-hp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 70ab2cc341b4..01733e5c95ed 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -209,6 +209,9 @@ hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
 	if (state1 == 0 && state2 == 0)
 		return;
 
+	if (level > 100)
+		return;
+
 	spin_lock_irqsave(&drvdata->lock, flags);
 
 	if (drvdata->battery_level != level) {
-- 
2.56.1

