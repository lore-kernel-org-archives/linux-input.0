Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974818;
	b=ahNYJxdR/0CQU0933AGRZgd6o5McbEXtnpY7VdCBxWb2SvWlkb6PweMvH3LBDpanO1By
	 UhwGQ4q0rbE4vnTQAGxCkFTY1C8TMmeeu9TrG2ETIfYZJLss6acc+LdCyEBCb8h7HKVeD
	 guVByN8eI5Zn5VGr9T2tFGJjkK0/WsMBh+AS3u7Fh94oW2GlcCGzmhRM8Ebr/tgGJ4PJB
	 aE5WkTRE17i+4dhwTNqE9UV+0aOfLDTrBiYd08pzXeiEYZPQxnTTrq4YF1clNAiAPmtrh
	 baa7W6TW2PLUIQhfplzbMmzTmv9ka5OToC/Xgm71MsPSZzT+xil4NTcZ7d+nFsu7X6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974818;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Gr7LGGo2RvNXrVtihgI8/xVtMuypux5uvxVHyRV87nw=;
	b=C4pxW0IwAPHxlfm++96dD+/wn0XUSAfeQu61qRxJsLmytzREGspRL6Ank/exs88Jg0Ws
	 6/MpdWdAyb+RzcxGXDUDiAu/FAq09Nh5S0FK42tPR1RrvYVAzBPPTisFUwYYXr8BAlv9c
	 WMlnl9Avtlu1fgS87oy5FuSYCicNktCv7FqxpBU/6N6H0bZO9zzsxh+u4bDd2t1HZmRrO
	 hDo+698XfJ9q+naAhFG/fJbTfvcK6U+88uadOVvxrRIsNsXY5m0ATRU+xpHP1i7R+WW5Z
	 s9ZpeSBEPE0oWmexZqe12lrfPxbzSdUT+rTQ0QdwQe31B0VRJZRTxh0kNwGcGSrXXWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=Oe1gbdLy;
	arc=none smtp.remote-ip=95.215.58.16
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5016B606A333
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 21:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5016B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=Oe1gbdLy
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O/mUbPMuHreh4/yX+v1gOaR2LMSco/jDquyQGWkSoMc=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797974814; v=1; x=1798579614;
 b=Oe1gbdLyuv0G8P9p/RCIpe5BxQm8kyONWBGN3N8lBPo+mH2W6ZMddhyFgHmVjQgJhS4taJ0Y
 +6kDMyNQlwCgFUj5M0hYHQSbTz/eCK+UcdfvBVzCpzuovI2au5ArQiR8ix6MaOZBy4h16Q9SoxO
 efUq2eoRshF57HDeFzWXwHc7nqznA1zIOWl8WpBm63fESKP3IZF6vodcBmXr/7Bd/Mc8OrwTY9g
 ixh/iRASoyD/6Yo0qJVVBJqW4WTmvnfRZbcTWAUPsq5vm3wyED24RchrNwgnmIkW3Gkiwhh+SDG
 MeJ1scUo0am2+7e2SuXcwHHIElmzuZVjbvT7MJ00OM08Q==
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 17d6ad8aca1d7052;
	Tue, 22 Dec 2026 21:26:53 +0000
X-Mizu-Trace-ID: 17d6ad8aca1d7052
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v1 0/1] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
Date: Tue, 22 Dec 2026 23:25:38 +0200
Message-ID: <20261222212539.695504-1-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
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

Adds support for IIO_CHAN_INFO_PROCESSED in adc-joystick, tested on
AYN Odin handheld with qcom-spmi-adc5.

Anton Bambura (1):
  input: adc-joystick: support IIO_CHAN_INFO_PROCESSED

 drivers/input/joystick/adc-joystick.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

-- 
2.56.1

