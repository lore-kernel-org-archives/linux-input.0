Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526405;
	b=ZayjFQV75s7FPJgHsyihGNat6DqOHNW4JVLkaerW/cbCs4Ejgz+3q0wJRynqOMQpKQ9e
	 1wwPpBL+PsjDjd+dvhkw/23dT4EVaSe8wVOhmLM6vtgBH2H/sWIQTETXtaQwok6ah8EcH
	 De43hrhyG4/5koZ4IjCDQ+Kn1cHqhBlt6OYf1V6qIDepX6PwYUuQZSXtVECkzHIGBfo5u
	 Nwn8cJ6wtLrdAa05bDmqFUHuXKb53ByK8SgRIAHIiFLP3wXgS4qaZD4PDTZOglbg/2eob
	 +xk4+lxohkAt3l+lo7QMjz/0tOBJk4fbxiG4bldZoTteW+rKK4TT/AaZbLdfV7F0Euw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526405;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ApRO1ggb1FEzPi7yxD6xo9lgKjCNVQW8KSMyS1dOW5M=;
	b=1BY8pSgxgTaB/J0/9VMFu/T7wtRuD5SZ3/DpIsQyEU5EuS3gbL9FUsCiPTyLCUiAy0Rq
	 W93mzT5Y9cVkaUjFfx11pIOXtk4fFnFgMvqh5Vao7IbW3aSbWhk1yGAz9zIeI5g0am6Ix
	 nuZw4XD/EV/OrDPg/Y17GmNbL8Xp2Ah3EGju7c06u9oZNhh9WnaJR56+y4vVaUbfw2Vzu
	 ZOfsa12VX1HJ5/hFQfb+clX0uxbdiZKE0EXfLa9TVMqq8tJfBxFmsa77HKkfVING9rEPz
	 Vi20wZ02Y50YGaccPjn5nk4bRHzZUeCK6WzPUQhTjWX6sRo+VN7rlDJC08/Bz9lq6QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeweavers.com;
	spf=pass smtp.mailfrom=codeweavers.com;
	dkim=pass header.d=codeweavers.com header.i=@codeweavers.com header.a=rsa-sha256 header.s=fm3 header.b=SZaD4g9S;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="zm3AX/eB";
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19739606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 16:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19739606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codeweavers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeweavers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeweavers.com header.i=@codeweavers.com header.a=rsa-sha256 header.s=fm3 header.b=SZaD4g9S;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zm3AX/eB
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 610E0EC0291
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 11:53:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 11:53:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codeweavers.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797526404; x=
	1797612804; bh=ApRO1ggb1FEzPi7yxD6xo9lgKjCNVQW8KSMyS1dOW5M=; b=S
	ZaD4g9SfvxHKMH2Zuhrgq3f0Tz6gu8m5II9ixwB8NOHLdb28Bfr/998SAWCawOMH
	mSErsWN2Y0Sfd6dPHjdlGnZBb2cCyuLDiA6jKV859+UTcTrbri+BKymasSGWGxaG
	t+o8vVyEbWncR6czM39MZed6dcpR4k1FeMp4xuI6TfJ04H2tPkoNiuKm082BIDhT
	FdY5X8mlDSzvoi4nLyCdXMARfS5Lma+PONuBozlG6az2NcTqvkgyYaf65ZnVDKtk
	aKnjecL85GXZQ50NSUVusbHRHxKoZuz8UCRvosoGoxAuMngBVKueSQEOzQGJna6L
	WlHiPp4PQyXGgG9frQc+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797526404; x=1797612804; bh=A
	pRO1ggb1FEzPi7yxD6xo9lgKjCNVQW8KSMyS1dOW5M=; b=zm3AX/eBK9A3Hcxm7
	h1HSkoWrOck9JVIcK7QNRrUqckpIz2zT66qg0195us8sO+wHCDA2RKPuWJS0yxAN
	iyXnXAaJ/uE1m22IhMT5y4/QVYDexPvVOwocD7vgQzUPXtwnfLxfsY8Y0DUu0aq8
	T+wT8O5rnrMnvCFNDd2Vp0asfh49HLZixElEMKfIXEJkSX9P/MjPYL1pbPl16A6f
	s3FQF86zpMv4oIAjiCVnL7qg6D/fVVDUi+byoRFYgcIHwk1iv6xXBKqct5YhwYUj
	RbO/P9V4uMaTNQyXBCSnjHnHKHvrzEhrBeWc2rTl5dFNt9dO7ZotOB/Zig0lMP4c
	CwOMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=codeweavers.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797526404; d=codeweavers.com;
	mf=PG1icnVuaUBjb2Rld2VhdmVycy5jb20+;
	rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:fPxjaEUrBdLAWhYeDGdNUKQkzQJRAsVEfGDUFFqV7G71m+C
	hVvDRyFR8B3PcPlJVD8O0aui3O+QO0GWtpfqCiOXPY3aGWazGslZAyApNjoDMsKy
	E7sii4U7YUHGR4L+DJeYXRyqtJUxGZzkzeFF4IKWRW9uTHC76kqAotVSKA/ZqBU3
	X5S/+VVRHM5nPLRvOHC72B7w850sh9lu3OSmXpGA8MfNX/lkQPa194e5baSwJV46
	A7esbiujHX+cpcFQSj8sjjI4BK1lybEqfnLDLmxDreQIJYnJbTiuZ5u63sbrsfrz
	ta/oI4jJaHFw7JySolK9zibwW50IGL2t/KYRuUw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:F8mLkcptT9PO6UhVCSugKg9wn0TKn24h8DtDlNoxaVw=:4QDWTBxuxTvcEmEAs7tzEDgsuNipagKpa31uCxDJEjQ=;
X-ME-Sender: <xms:hBMkaz1wEwBnHJY5LBfTFy1N8Cih-6gdHGtYAp-fzNgJ9tYHbiVDNA>
    <xme:hBMka5FYiEDaaO9tr93Y39XkBoh0ld-mUm_YisMM6NOoi6OC11LAs1YDu3eo2vhwl
    i1pK4o5zGsEy0NARfE_n8G34Ywp61dymKKCw49X6HlgIc2f8HLWM6w>
X-ME-Received: <xmr:hBMka44JNstLFJCerUfmdQcbADyOWjFabjBlljTXB7OX7Efnx1YbRRqkm8Zu2aqqPQ>
X-ME-Proxy-Cause: dmFkZTEJiUDWPumNkfWj4up1o1NNj0vSp9SrHRfi8hDmIb4UaWL3CLxJSQSrp9vYoaLl7f
    m0mAQ9BKhVc4urdANsmPxUGeXYxrJfBcUHcQAxhmBqDNOWyvTpinWsp+ZvxzL4jy9c98jC
    +kyLoo9f8bxpgvXfEeKnEjf/4wphxGWJt4bnpwfbtRAqf7S2w/H6Gji+QpSqnUZzZ/X86f
    9DBOStIkI4UtgTNkQ0Ytz/+en0rROaqhqGNMSKkp5EZWRCGAMn3yT6cZawyg0WjGi/9aLk
    ppJw16ezil/dxVrq/6xGUvU/xaahwnjuJd4seEJ7xwbMCtDBjtrvWjr7aOV78Rpd1L51AX
    RB99NfgT288NuWfN+02RupZUSQhKZL1o9Svrhcgt1f2lEyuPbLD5IX0WGg7sJwhaIE8gCZ
    C1RlfDgGGiIjZoJrwskFTRyn6109DJdfx1KfPfA3SF5uu4cp4g7ylnORcfFWYh6GxAra1V
    tundgN8It1PXC/6X2yvPpBsWW7o8j4nKIDBZ1ls4eds5SAxdmwoNazCFoJ+12LfSuIrjP/
    WhO5U4eLnXbaRuQAi83DUbXSlyuy70XJ+V/rD/g5Gjzv3EQrjMHUNcEdQvncNQ143R+QU5
    01qf+dGvOls46yfQwrYOdTW9TOC6E1PlTr4v8qqi55Myu7gMCb8A90tqbfgA
X-ME-Proxy: <xmx:hBMka3uzn975-Wcd56LPcncvjGywtYt2YYTc9tb5HJbSLxZ5itpWqQ>
    <xmx:hBMkax4j5RHWOGwTaGkaxvcqmkqRwPFfywCes136fNxoBnpjFbO1ag>
    <xmx:hBMka6U1Wy7r5e095AdZpdRhPNtY-V54h1UsHcvR89V5Iif6-OwzQA>
    <xmx:hBMka78oD8Fh4G6Kg0YTNlJ4uylMvMoyUKIpNpbriUaPnf6YsS8m3g>
    <xmx:hBMka7XkFRXVtZpOZT-mFj1nMxlBA2wXdSL3IbV22ASVRaMnksOuupbF>
Feedback-ID: i09464b71:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 11:53:23 -0500 (EST)
From: Matteo Bruni <mbruni@codeweavers.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	David Rheinsberg <david@readahead.eu>
Cc: linux-input@vger.kernel.org
Subject: [PATCH v2 2/2] samples: uhid: pick a non-zero version
Date: Thu, 17 Dec 2026 17:53:20 +0100
Message-ID: <20261217165320.7357-2-mbruni@codeweavers.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165320.7357-1-mbruni@codeweavers.com>
References: <20261217165320.7357-1-mbruni@codeweavers.com>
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

Just to show that it's correctly reported both by uevent and
id/version /sys/ pseudofiles.

Signed-off-by: Matteo Bruni <mbruni@codeweavers.com>
---
v2: Added a commit message.
---
 samples/uhid/uhid-example.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/samples/uhid/uhid-example.c b/samples/uhid/uhid-example.c
index 015cb06a241e..1aa5667ed52b 100644
--- a/samples/uhid/uhid-example.c
+++ b/samples/uhid/uhid-example.c
@@ -185,7 +185,7 @@ static int create(int fd)
 	ev.u.create.bus = BUS_USB;
 	ev.u.create.vendor = 0x15d9;
 	ev.u.create.product = 0x0a37;
-	ev.u.create.version = 0;
+	ev.u.create.version = 0x100;
 	ev.u.create.country = 0;
 
 	return uhid_write(fd, &ev);
-- 
2.53.0

