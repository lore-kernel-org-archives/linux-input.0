Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148297;
	b=Arys/4noRqsSLp1Dnush7nQCEyRpPaA7BuKH8Qp9XOKiKFOrxnaDh5exYQqDkySlqGRX
	 dTsU1xPDucmPdELoTZNdEp0hhgAlgJjnjGXOiMkVNq2xs7CIgMn9n819w/k4Q+WFbvLe/
	 jrcCAzpL9s3PM0ezD7RkMUOms4fDX/JTbdK3id9l3Z6h/uGXYjVIEsl4lS4BEr2nMkLyn
	 /Mkz+JOwlDS/cU/tQhP2sEjddK62LiJKBJYQPZeK4P4ms/+cjVNbVG9lTgsq8ACceTrCH
	 WCZomFaHuIMgREDjpC662vpMuZmC6NjrjuYJokduf3hnOnTdYvBiIYQmW6l/yvuvzXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148297;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
	b=J0zQxZlpROW7pdd9ERT00qTUbbBQ6IW/g2MQsrB4/X4pUeYlub0XWmwCqLNW9FFnc5lu
	 OGq1hz7TEpLpvNdEb0SSJ5Xc7cOJRaijB/3ln8Q+hSvf4k++5lfTGVIavoyfXshE2NVPh
	 U3qxqdDc4A2BP+9WNuigtlWhD/zUp2z9B7fi+0Zr2/r2zMZK4UFsAXIze8eztO/B9v83e
	 OeE1H1R3PrisuFJprVhJ2HGXqabzNyGyTZRJhguBo9q8gaRajzgr5mOvSZqKia4/3dM/k
	 lbw8YN5q7uVGQSxaNFdiD1t2apQ17/WATpMLxtuG0gF7P5GeIz/51f3KEF9yGBg4lWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b="KbH/PYqa";
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4638606A32C
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4638606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=KbH/PYqa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148293; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
 b=KbH/PYqa/RzbuAjuigJHSnwgO++9iPMLYBARzuop2PGKbSgT9n4Mf2mYYJAgUzuvitE51
 JPHu+LtUjlqHDd2LmQ7Aoj6hpqHFlEQaum4Qp55rxyvJGPHpmVA1LTC5Ub92JHVF9CBJPog
 FbhV0FPRqSmRmZDEhEMnAbFZVuEFO9TjWctlOyZVsYDmMIRd8rjtRt2nEISlzW0pLN8e6mt
 MAewgUrf6FnO77z+KR6l6aA051Pw6N0X+iqSMkX23OYZelUmedbYXbuGnbMEIl2fvPVQ956
 N95DF/Y/50PJODvctpszq9A9deoPfx9VYT4F4k+Kxw7MsOydClvAi70FnsqA==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMi-4o5NDgrr47U-nf1c;
	Sun, 13 Dec 2026 07:51:29 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 2/3] HID: hp: Ignore out-of-range battery level reports
Date: Sun, 13 Dec 2026 04:51:14 -0300
Message-ID: <20261213075115.553207-3-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540swXQT3SD-p
X-smtpcorp-track: VJ3SELNRl9KE.5bi8i8I5eysd.EtCrTw7u5lR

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

