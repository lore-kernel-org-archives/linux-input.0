Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248352;
	b=J8x+r9zdXNHCfCnKao3KSPERIrFdI+BND5X+kjrv9L8ZArifisTC8p+aZXEC/8nO07WJ
	 ryCVeqUy5n1sd+sKdV6sIT7jnF0re7cSNp06FXyB1a+z+oe2k32h/rDx3+2FTbTGcyVlS
	 8mrgdnEtru+DBO5kMI4CKJsQk1t49sYM23Q5K4/bArRYM9THZ60ZxAW5M/JtcXbPjDnBM
	 ZTuZWqa6vgrhYrLDbWFgHWxiLQb49GO1D4uCmrhqXzg5Io8gmn0fn7ybHrNjRroPlWpWm
	 HQMQlIO0j0tgit3OdSLivrlq5dFTCYU7lr9XcWL6LcX4M5H+laN7qALSmAH5DTT3naw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248352;
	h=Received:DKIM-Signature:Received:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lhQHCzavdNrI2cwCh/ov7AHHMFEdznryu1Rp/TLw+8k=;
	b=LF5YB2nTfiVj5DKO6mjk+zKNYyiD1MNIhkEO3ymUmZUr95c8fmabfu24f1UtxGfgCN4k
	 izaAzcNbEq7imWWqJsDu334avH+SlKnk6y/fFohbDUW91C/OC+4TPak8TYFcjfFT9ZHhs
	 MZShaYK1vxWK7o+kvi3TkdluOGaubnNu6PAsJtKjgjGkRLMtjRGaKexrgI9dhyUYRklwu
	 H8XWjONVqWD7UmhGYNtdBXEWp7jN1i9BtDsuxhkr0JlYq/eGSJvMVSKFpQKpkdjORhxQa
	 jhlAXYmw1CJbiFjCW1w9mtd0tzKzcjABsoVfDlH7Oz9a47klbSU++qwyO50YP02hA4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE+g9i2z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E17606A322;
	Wed,  2 Dec 2026 21:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE+g9i2z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796248351;
	b=NRgIZVudaOudCLRomoYRG2cYew5TGeHvjlHgedz5x5HMjhqG48hqEbzND5dbW5TYqd8U
	 g6a6Neie9CFMt3RmzjMEDY7v9jqJN72sorRA+gpSnb5ros4mdaymMFLcC6mqa+Ah7zFsZ
	 YLnnvSl0yr6MWsBZDpJEkFYuo8c8rOMKI+hfXmXMJjmeOp/ulITGVfJC11megmI49cfIU
	 fLFBFQVg06jou70IkaRDT9L7PlgO4eN1ki9hDYEcTdYalTOhMw7aRqJLOkg8lV3cQNwyZ
	 yeeSjP3cfXktdWdBl1MwRqhr+9887ViFvl/WQQ4qcZp9vQ2rPhv8ARFMA45YBjwXHqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796248351;
	h=DKIM-Signature:Received:Content-Type:Content-Transfer-Encoding:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lhQHCzavdNrI2cwCh/ov7AHHMFEdznryu1Rp/TLw+8k=;
	b=EZGq+ixFLJyRbUJUxEYLgEVsEgzfVDuc86+ksZgGTq2LCafcTNOX2/xQmF9slL8zn2JC
	 RkNRY3hSwH6zWslPfwz2vZHwwqtgkQ5EH6E/83CxZMQfU/34RHB9XZWR1P5H70JPSeWxA
	 IHkbNOq3y8VksoeW7jZ5u/s1yNT8NMo2sFPq8PJdGNwhP/+X6zDX7DjGdHcNRP1KFmELz
	 2EFr3lirqvI6PjgfcRnBKjj81MYODyUSHL2JWrtjGvt4lmfZVdlAv3ED+gGRmLQYN7ZRY
	 OZzK0apkpenOardiXaXXmEKwN/64M2R0t9cz12PtGwGONd9Qml2CAfjwLqLpINpsK9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F9B11F0089C;
	Wed,  2 Dec 2026 21:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248351;
	bh=lhQHCzavdNrI2cwCh/ov7AHHMFEdznryu1Rp/TLw+8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=FE+g9i2zJRJf6IVdI8QgXTVtCnN1W0yxahzdrz6kRQ+EHL0oPmZl0ta62LsrF4lS+
	 cGCqWIicVxJ169lupmPHaaFodRkwvHqRnMog80zcBeY4w+wwJZYqxHLgiL/xMbvjYT
	 WqQzYo5VUCL9qptoEBmeja6WVouktMDhXftwie4L24K02sYAWIeZU+KGAMWv0oxVMh
	 +tr2K9d1AHEXiNlrMuyd09fDc9vANPSAtcd/0DFgSeUGS77EWcs0OLCi0BzA7vA6hF
	 jM4ckIrHmjU/e7Zqgm/zvIGi2cBSx1O+bUVKchvFbuQGIvq23WyMx51IiijZUEjZL+
	 Ilgf2gVIPrrtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08BB34F68D;
	Wed,  2 Dec 2026 21:52:20 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
From: Mizuno Miotsuki via B4 Relay <devnull+founder.crepuse.com@kernel.org>
To: dmitry.torokhov@gmail.com
Cc: krzk+dt@kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, icenowy@aosc.io, conor+dt@kernel.org, 
 robh@kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v5 RESEND 1/3] dt-bindings: vendor-prefixes: add Nsiway
Date: Wed, 02 Dec 2026 21:45:21 +0000
Message-ID: <179624792144.94024.17930611568450859724.ns2009-v5-resend-1@crepuse.com>
In-Reply-To: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
References: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
X-Mailer: b4 0.16.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=918; i=founder@crepuse.com;
 s=20261012; h=from:subject:message-id;
 bh=WXZF/+u+SPxCj0mvhT/nD0fF7Smil0RflWNMJKJzf6A=;
 b=owGbwMvMwCUmds2G2fVJ/hLG02pJDNkCkwUVNoVufHSLmdd0yw/fdQJL09zPi1s/ztntpF370
 95D+8WWjoksDGJcDJZiiiyzRdnLDzWvuDZ3QpMdzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjoGPMwMUpAFOd5cXwm7VvqWX6rqW3v016e2O5+aPpXLsO83A8ml89J23F7T0reqwYGZa0smn
 xL/E0+CORzKz+8dsWYWbvEq7PEkWLfa8uW6V7kRcA
X-Developer-Key: i=founder@crepuse.com; a=openpgp;
 fpr=9B150777C283A8D69D90823E16D63C0345E46FA4
X-Endpoint-Received: by B4 Relay for founder@crepuse.com/20261012 with
 auth_id=1166
X-Original-From: Mizuno Miotsuki <founder@crepuse.com>
Reply-To: founder@crepuse.com

From: Mizuno Miotsuki <founder@crepuse.com>

Nsiway manufactures the NS2009 I2C resistive touchscreen controller.
Add its vendor prefix for the touchscreen binding.

Signed-off-by: Mizuno Miotsuki <founder@crepuse.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index ba2002969373..a180012054c9 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1214,6 +1214,8 @@ patternProperties:
     description: Novatek
   "^novtech,.*":
     description: NovTech, Inc.
+  "^nsiway,.*":
+    description: Shenzhen Nsiway Technology Co., Ltd.
   "^nuclei,.*":
     description: Nuclei System Technology
   "^numonyx,.*":

-- 
2.56.0





