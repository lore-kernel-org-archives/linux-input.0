Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698029;
	b=duwJ3VhXd40Tsm3yTAPFSFwwBeooSd2vm72VT1K/801vrOsIpFkX1lhIx1enDNU7Olgf
	 jlq7TT8/2H8I9xZXMK06oE580vtyd01/eajiQcLHYgEyeXTdwNb6YSsMYr+9wuoacmFx5
	 8MjXbARnu3q/f1xFE3kv1+JrpI93ZQzUGKjmiFLoA3sCXlwWGYDSKUpv1TIl+18ufemIl
	 dUHBQ88k85U/2ozRxPie+4tiMni6wFxYaES6ZoFjq8O+cjc06iQF+Zd3npMctlgRgxG6e
	 k8TvT0e2O61Xk1x8Kqp0SaRFNSFEICLXgOOpmDxLJNGVw/tAxNEG9iQn0WTP8avvrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0RuOYNTRWrFmE8NL3Jx9rnOvnk83FZM3fVcUApQOyy8=;
	b=hHC/sqnYMkTqEs4GuviYHixwTkWWWX2wwv2eQjBMkMsUb6rSGcHFnoI3fXiNIdVYaxmX
	 BnOZZBheizUHisNwn5rADyepD8JIufRF0qc2oG2vA6AoUYgMoP5b1u/sCCA3ytwEjejD4
	 VDIH4aWx71ZAiUl2PWmr5SQUqd3X4pY04CeUpjwD7W3KUCBdf35AHM+HarZRwVF2jXbmY
	 4yyYtumsD6tgkNSyHCQ+ttcexS+RP1YZptmhv3Ob8FHmca1L9Yt9UN1hml62aqDdlGMMq
	 0hizpNeGiDmpQMYDLSZ2wVhyywQNhaZtUDXbDBwfV4ax1KZpqtHoIyETq0qYcM4WTqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b="OBEBe/GM";
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D489606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 16:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D489606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=OBEBe/GM
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 7FB50240028
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 17:33:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797698020;
	bh=0RuOYNTRWrFmE8NL3Jx9rnOvnk83FZM3fVcUApQOyy8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=OBEBe/GMaZ3JssDoE02mlurWqZsX6unEW8JLW9CSRSlLUJSW9vua/qA38tgOt/mR2
	 fcB3UUZtYErPWzFpf+npdMilNq49wKq1oN5xpiUm5ypvhUyAcXeEGab3jDGE7sHHQ5
	 QOjwd//ZdiAuQxAZU+xGfGBckmVsJhBBEy+DZs/ozm30CP5883dcvo3Ukk5S7myXmV
	 QnWTSaS/5J8pYTWZYkAJqt+XyiJWtCu2kRkx6k/GGQR1GIQR3mBtfc17KwfOtBl47e
	 njfmC1KrrSYnwq2RlKU1WYAhoKSjj7F41IIvFud7UJAatLqfPL+l0JCGKQAmZYbxP1
	 s+ngdhl8dKsuQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4js97l48Vjz6tsb;
	Sat, 19 Dec 2026 17:33:39 +0100 (CET)
From: Benjamin Blume <benjaminblume@posteo.de>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Benjamin Blume <benjaminblume@posteo.de>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Veltos-Core <veltoscore@proton.me>
Subject: [PATCH] MAINTAINERS: drop HID HYPERX DRIVER entry
Date: Sat, 19 Dec 2026 16:33:40 +0000
Message-ID: <20261219163304.55529-1-benjaminblume@posteo.de>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entry was added together with the HyperX QuadCast 2 mute button
driver. I contributed that driver as a one-off fix for my own hardware
and am not in a position to review patches or maintain it going
forward, so remove myself.

drivers/hid/hid-hyperx.c stays covered by the HID CORE LAYER entry
(drivers/hid/) and linux-input.

Signed-off-by: Benjamin Blume <benjaminblume@posteo.de>
---
 MAINTAINERS | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index a5b2219..3343b27 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11878,12 +11878,6 @@ L:	linux-input@vger.kernel.org
 S:	Maintained
 F:	drivers/hid/hid-hp.c
 
-HID HYPERX DRIVER
-M:	Benjamin Blume <benjaminblume@posteo.de>
-L:	linux-input@vger.kernel.org
-S:	Maintained
-F:	drivers/hid/hid-hyperx.c
-
 HID LOGITECH DRIVERS
 R:	Filipe Laíns <lains@riseup.net>
 L:	linux-input@vger.kernel.org
-- 
2.56.1

