Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544687;
	b=yfRPtp2mYWSbjXNTln8SyF2RswVDs7G6Sy+7DZ0IaY+dtjubt/23dbrG4pZFTb1U6lLO
	 xMRnNHVSPnFuhmVZRbRHBXkYZ/LLfgJXvKi1PEmDRRHLc6Y8llxTVM1FBCuMzeQrvgekH
	 0wgXAdDtlWv5gfIlSaBUYc+FtFXP6V01NPezxzuj4R8kAsAhgOzt4V0ttIXg/GEluHKeh
	 eodD11WRYLUSh14kQ5byFls58osyJEBfnX1iGtsDuEPtI4tIJiwICg1+pRGjUE0cyK/m8
	 a9c+YPX4a4hjgNxT3H+im+t82ZeAaf3o/VLtZGlbcBmuwe+oFP3tiTVLwgnC737F8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544687;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
	b=f/532qrcYRAdbAAB+KFQKcMt1/xn0hPfrh7+HOX39Nsm7/KW6UEOkPvV0CWlNO/hIfdX
	 3+fW5Pfj1Z1k2xlA6T1f2BaWimsUjuudNTJMZcF48KnPaHXzec8nHZZkD3LFbqXYIX/uu
	 FF1laC3B2qlwG2QyxAf/XndBtKT4FrUiR2xw4A/EXy5d/BJUB5nu/X0vmcRJ3aXbql8ak
	 ZlSS8eSCkIVFRcnHCQqja1fMK0n/rN5oWWISwXGVp3OqqqfeO2ey0LM24WUwIThU4vpV9
	 tdBP77Urnj63T31/ndNjgFc4eVGIhzNL0nJJJ62MTVtNDqxKqTdCErnClG5ez4HGPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b="Xz4/5mDO";
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77F1606A33F
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77F1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Xz4/5mDO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797544685; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
 b=Xz4/5mDOcVtwNKvTyxQYvM9qHrKxJ9uFnNzXMCRop/lQsMmKvgteAeuTa1xrsCKYE2mCk
 ZJgBo8ZAJKGCCYMBoxgMBgJDptDD6ivGK/3c1PcVAkMTJ7UClEWV/wgbebfJ151uG1r1CdJ
 dGRqxy/aJCGDCesop2vcE5Ie8k8mh3Q/TANJSoRIm2Y2m21PbLfiJIASp6HSTRdr9j/BmZj
 eW4zRa4H/DdzKFq+jSs2axZOQL5YhKEy2yuV89PTnvzOBRBzcOlOwsd4Vhe8MO/VVp7zqXJ
 4yUn8YNBPrMkKVwlsL05KBERGqbcrDqPHUW678G4XosrvWYd/IRfRhMIU9cw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xeJU8-FnQW0hPymoy-KhAX;
	Thu, 17 Dec 2026 21:58:01 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v3 2/3] HID: hp: Ignore out-of-range battery level reports
Date: Thu, 17 Dec 2026 18:57:51 -0300
Message-ID: <20261217215752.707057-3-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540skRoDFb9V-
X-smtpcorp-track: IF8aKPxw2vwD.xyJ2K586k0Rj.eSsaQAYRf-C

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

