Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526404;
	b=x3mjfcSA69uuiTjHYZ1xLmFnBu3tCn3byvcdOkVZ+b6JfCaxoxOz+Szn7X76IOdOElLj
	 p83Cl+WatuxbEEtDzpIqtxPB4Kiyy3PhUo62EMZe5m06N74KMeKHIqnBg7r+kzSCzcloG
	 WVosP0TMPl8McS5Qs4j32e5StGhx6hii7HcesLZY4oIpEHjiB/Vb+tOUiQE/QZKat64bO
	 3bMBHJGjNQGft5oEq5RAdsEiHdleYSvw0qOn/LntGpFIcW9oSLCVdITBtfxLp2arbJkiT
	 r/bR38WJOiVtiV4oNugSg3FIfZz0QlZjVen5PPHUrKWs6dad9c255oFu5XNXvSXhdTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526404;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WRCbY4d0VMnoEpf+fzc1QRO0Cn/Tcn8K7qhmnYfbd98=;
	b=gQOAd/MHzWubvIJQCgPRl04uELr3QU2wRmf8KY0k1ZWcqrSHYThyTH5F5+wDKt6lOCJm
	 2wPp48r80i3hclCNSmxX97vvPwkoYacKZcFowpcZdIb4y98ryzV6z19g/MOktTLdu7k/d
	 bKiiziEcvwJP2+fMD0ygI8Wg94D/+5J9pB3hHNi+GBsbihVgC1AwX/tZ2jAETLSBWtPem
	 qPmJi51oyTHdG0BaEr8iSRie1te9veh3TwDJJdAqdS2+CNuonO8SUJ/kWG3uNcb3qPowl
	 sEMyZ/kABxkl17AyG6xI/ML/7eJqRumI8pkMY/A069RD+FrK+TEYZ/PcL7p5HM+4xPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeweavers.com;
	spf=pass smtp.mailfrom=codeweavers.com;
	dkim=pass header.d=codeweavers.com header.i=@codeweavers.com header.a=rsa-sha256 header.s=fm3 header.b=lTjF9rQp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="nCO/hyWB";
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09107606A323
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 16:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09107606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codeweavers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeweavers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeweavers.com header.i=@codeweavers.com header.a=rsa-sha256 header.s=fm3 header.b=lTjF9rQp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nCO/hyWB
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2F4D214000FE
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 11:53:23 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 17 Dec 2026 11:53:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codeweavers.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1797526403; x=1797612803; bh=WRCbY4d0VM
	noEpf+fzc1QRO0Cn/Tcn8K7qhmnYfbd98=; b=lTjF9rQp08NDk5R/mTgHOsA0A6
	sqWoRXSXWum7PGR4dP2a99rIV1ZkJQLV8vCPmRFGidMkJZDTpqx3V7ZproR68kcM
	2PE8DR3S15DTPPBObXkHUJHJT+EOXZvGgT6c39rGKM2zUZ89kFofNTf2zeMQEEgc
	ZRMJpI5tVjoHp6svN+WTmtrygxexYH55kmQNQFQ8kmYA/B9WPUf+ONNpmx6AdV9f
	QyvaCG38obz5WV1ug1CPUZLQ5HfC0zA9TfyMtqxUF44YE2B0S25RHP6/hz9uxtqO
	qYIJp3InN7CO79iO1364XRsgtJzMszHgSR5RzckUra7/XJlLlPQN8NlrcGnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797526403; x=1797612803; bh=WRCbY4d0VMnoEpf+fzc1QRO0Cn/Tcn8K7qh
	mnYfbd98=; b=nCO/hyWBagy4Iu/UM6mwtaUiX9Iq6Wp4XfR/8Dy8cQKI3a8iXYD
	1NNZVrWXL5Ubz9FBqrV+djLf8ZQ23GPVBrv3LIvXkKRcUEizaZTub3cMolOm5+Me
	uoT3xLwK7OoWDntXOTWgEfXXTq0DeFtaDrFNkAPSmcZn1MLJLnPbIWPl7BmJfH30
	GID7Md0pivgAse9i2iwlUgzyKpbSsFAbLvs4F6meHImabIyhnPTW4J5aFiQITsc0
	EsLDWR3T1HVty5vGwgrMdR/J8l5xgO4+9c2ZL0+dqKSdrY3PvfLpGCuaV9io/2ge
	QQ5qYFDgK3yK6fmviP5cwE4aQP2FaYChgVA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=codeweavers.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797526403; d=codeweavers.com;
	mf=PG1icnVuaUBjb2Rld2VhdmVycy5jb20+;
	rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:TQ9jY4nzsIP4CSJiyP4YyNTxWLbX2P6EcRbNTZkDveJPii1
	crBaEEGdLogg7S6ke9b6K5ulAC7yxwwwo4tA/ScS6b6leGZpaIi8qv9Evfob3Z/E
	mz56R++lHMU+rtug0mGZ6bGJVMhkiE69XBNJ2h6cLgLBO2b/NGqccgUhdltSxCij
	abBu9EIrGfFlmwDspFykDzZF9lNJHW7hyx81sVw5B1aJG837W4WxpSnlEsVRvc7B
	4N9o/DR+zSIgbQ5EgZl1FkA4Na3WoCQMVPVq4sGdXzzd2nL8o8w08B3G/a5GB+VQ
	9vbVuz1HLOz2G2rPQH2hwawVAv7Q+Yf8ar+nLEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:/ecpBgDlufRtH9bDMSPI4erdKu17dpJprHcBRe9u5y4=:6shypJ+sT3oq1kObhwqfE3yR5garBOyeoAbtDKMgSwM=;
X-ME-Sender: <xms:ghMka2wGr5dkXHoigCgBQlc-Nxy25jcxltn5HC3EKCLf6ve8Vmry4Q>
    <xme:ghMka5SECczTPDD4aIatSsUT99bmxnJld68KSp3k7kW3UM-AVRrRZgWuqPYXkT9OM
    MoR957rjePaQTZBbXb81Ka-m3iMoCaGz95u9yNvo-Rft9fylgParQRd>
X-ME-Received: <xmr:ghMka9V4hGuBLQsXheDh18MpPowc_Atz5mfjftZ7pnCEWlbsFbt_OXLWeF9xvXWU2A>
X-ME-Proxy-Cause: dmFkZTEnBLj+OnN78kAfh36cI9cTWpvYOJvHGcknk7oUd5KavsTwtaq8blYmbe4cT3YEHf
    Jt/XpzCB+HaU7w4VKzmq253wdz85o5V38jgNQZCqOziYMR8tDL4acvh2OUsMDvdplxS0d9
    EHVb7dLTXzXdG4Fkq7yxxdXRNR2f3b6ap2ns5IJnKsmG6Lylcjkek6mOm9jfplO9ajTM2s
    CRn0JffGa+/D1pFtrD5B23suaEXnxe4Yo1qEK7L6EHXP689o2B8fuUa0poou51OOs9gi58
    mrjH+QeHSHEnTT4zd1TIYnKDvedRG63/GR9bj37SqE6b84Nx1EHjg8Oor/cVblhHMonWQ3
    EaHw1gojVLz5q/ecJVzF0PbPAZRy8frmfrelpgRl7kg35lsqUYpv6vMTcbcJhSt4L1f7qr
    E2fUYzBbc2t2r/KXmXXjh78VLkfpvfaQBc4jrOpgpBNdkoC+yFMgLmQpX5JzDMMQKv9v0L
    mkwplMwmtklFpT/ymc1imSDsUJJ2gRdj0hzoC3UDoljowzBpWpIi82EtB3W/dyf3tO47Jc
    PZ80vSa16QmVacHoKVyMWv3LThQ8R6+LiM9YoqGmie/7JAbM436NsbqxB3IX0Syj0UXHX6
    xVMbAufWY0r0HvmGVKD8gfYd5MXEMm5ujrL0uB8eOq9v+WmvhnpWvLVPNFlQ
X-ME-Proxy: <xmx:ghMka7becr82IgxYD9UkxiLN0WpkBtC2UdQ2-sBW-eW_6RL2RFaKfQ>
    <xmx:ghMkaz2NCYnmQbYtBgZkqh0gydXY4RLxCUFDw8Iad6XOXS3Wm7DWcg>
    <xmx:ghMka9g-yFYif0Vols0AQk5K0bteIKRYn0V-6-FLiA2a1S3lkQjO8Q>
    <xmx:ghMka3blw6KX4G7nQBSkksauuqVXJwhS2Jg2HEPzEtAcNoOnS5u9Wg>
    <xmx:gxMka-AqNp0yYS0YQcFAwcyNidwkmYkx67Uirf4RUCYU0CQRxa24INdD>
Feedback-ID: i09464b71:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 11:53:21 -0500 (EST)
From: Matteo Bruni <mbruni@codeweavers.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	David Rheinsberg <david@readahead.eu>
Cc: linux-input@vger.kernel.org
Subject: [PATCH v2 1/2] HID: core: include product version in the uevent
Date: Thu, 17 Dec 2026 17:53:19 +0100
Message-ID: <20261217165320.7357-1-mbruni@codeweavers.com>
X-Mailer: git-send-email 2.53.0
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

Currently userspace can't recover the device version for UHID devices
via the udev API. Compared to e.g. a USB game controller, starting
from the HID device, one can recover the version from the PRODUCT
uevent of the parent USB node; there's no such parent for a UHID
device.

This is going to be used by Wine, to be able to report the HID device
version for UHID devices. You can find the corresponding Wine patch at
https://gitlab.winehq.org/Mystral/wine/-/commit/5c2d90f7a4d13c92b10b5c4d82171d22951ea32b

Signed-off-by: Matteo Bruni <mbruni@codeweavers.com>
---
v2: Make an explicit mention of the udev API.
---
 drivers/hid/hid-core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 4a47deb9d833..918db22e8310 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -3004,6 +3004,10 @@ static int hid_uevent(const struct device *dev, struct kobj_uevent_env *env)
 			return -ENOMEM;
 	}
 
+	if (add_uevent_var(env, "PRODUCT=%x/%x/%x/%x",
+			   hdev->bus, hdev->vendor, hdev->product, hdev->version))
+		return -ENOMEM;
+
 	return 0;
 }
 
-- 
2.53.0

