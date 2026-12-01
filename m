Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154973;
	b=V5CHGJbQXRLlMMnKb28vSDpkjYsJU3d9g48Hc1TVSSn090KnXdPBaETCsJHcwofpkjxe
	 2z7pZVwlkUa0dqVm49QmpSggxWZwiLqe8UPLjoH406b2e/QAxio7lNUrNvLFhxnXkHV/r
	 1jJd9MtYALdl/PhsYrYsngQd3g1VJ3SCs8tqOb8+52QKnRYJ+vgbn+7NcCyZulKQ3ewtM
	 YGuyHv0TMb1HqiOm/744plqcwOouEDLRcgaZKGwy54Zsw0S365vOFFjyGvDeCTOX/ijWy
	 /0CvACiZS+D4oEe5i7kUs57uUk3MnkD5x1j1JEu1FctWC7Dh+lW+VlJppTi41QPW1zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154973;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=rCHlPFQ/wCpQBK/LAra9xBiYL/MDaMTSRYWeloASQuk=;
	b=AhG+SCrEMjCoBeqmmio7QKIsgs9WMPysw9RMtcd2Vmxdc0LCPOYLDUB1XieOyAD+HhFI
	 hK5uDLOd9LtsVSVBreXmD6FAai15j+YCROUhnpNvpKZYffX1d/+lCBCwNQffPuMRiKC2+
	 RjpFxIBqQpPd7tdterOQCICh4OIxJ8tZUxwYzXIkAZ4K4efEEUTPQxK7KedQhc99JYqOo
	 7gm5gV5u2GxAuDO/AxB9kgVVvBpKnH+8kRgxt1FbYg1ePDQm4spam5uujk3jYJ3MySUKG
	 H6ftk0CWboXjMu91+cdD9Kp2Lc4XGDtZCGOL5upkxpyvly9QGNRAp99HWeRGv0pk9nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=oE9Q7b8O;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="gq/ICDv8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94645606A325;
	Tue,  1 Dec 2026 19:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94645606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=oE9Q7b8O;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=gq/ICDv8
ARC-Seal: i=1; a=rsa-sha256; t=1796154970; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=CwNSsDvHonGO+YBGNHOCiTbgA/ytJjD5MzZtMbzc04GmqX7JLOJdv+A0k1dHI0z56C
    3W6vAgl6wDqngwBdm8NdfWkEr0LSIh3AF5MdwG0aML5NGqvOtUltz7Rtga8LWVOn3nUc
    JUagcKg97o0oQNwAnng/H+Pxa1jarjV0tQ726hHwS+gs2QF+lNh0eWofj175q5sEdAjO
    +UxWceye3a5VrcPSOyN01+etVJFgIwRgprqltXIek8BVK6H+Brp0ydZWrXjiG25yuSaH
    5fZKyQNceuVaAHdiWyya9rFvZNIDH5UYol2r6tmimMPRfpH7t0ZXwwHsGaa9dCx9EPuh
    yQaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154970;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=rCHlPFQ/wCpQBK/LAra9xBiYL/MDaMTSRYWeloASQuk=;
    b=ZtHJFwRZ+2604UZqpCrUUBzG7kr0Jt5ts8xy8ghTTudR1UubIe4/7wv5+E5RmWfNPt
    7fHvMfuI2Y1x5H3oQBTg6mffBB0WY6uhm7BQqc/eJwKD0blFB2pHDi/fLERnEuXtn3ZP
    tqjITdRI0SLs02tSgVWb60IvPnUZg+p9+oy2vKalP032OB9zww4ZYfvjHAjV3mHtLRi2
    fCAxLCPkjBMVFrh2d/Wbbq6Nq9JkbyWiNh7sgAjx/Iks5yBeuwtDbm+jt/2BXwKd7Faz
    YTzmmlwgkgVzx1qJOs038Rqdlp9Ewk37tiPma8UXMsCu6mLsf7464Juv8HLpk740qDmK
    Iavw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154970;
    s=strato-dkim-0002; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=rCHlPFQ/wCpQBK/LAra9xBiYL/MDaMTSRYWeloASQuk=;
    b=oE9Q7b8OYTAX5DvydeYyuLJGAk8OLaVsxbdEbLeInY2fy+24sLmxNg/lh9yN0n7YTc
    xiWSd8S/5vRDi+d+QSnYS5jcdIcc3FRLO0KpEb4zzOdlxTL0pHD6jL8g2Zf5h/nCtaSW
    LzYykpnl2yinIiXikZveK3SgAsNlp/E1YUFhHlprUnug/2GJCLSUne1Nh2mN9JolAFHC
    WcH1jCIYB8JSpu/Zj0xNve9/deFfRocA2qI9w/uZQV/tLTy+TXEBfdQ5icMd436jfKXD
    RNVvmArsmid6kg9pD5gLGQzUO8aODhxLOmfhAunkeYinRouvMgxPb6wMvHjlU4oj6DOw
    gJ1g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796154970;
    s=strato-dkim-0003; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=rCHlPFQ/wCpQBK/LAra9xBiYL/MDaMTSRYWeloASQuk=;
    b=gq/ICDv8+Btrdi2D0Rxd2PZKyqnHZSDrFxM3XDtjVILpIZzWdWy8XTKS+anL4PLWP9
    8Q5ZBsS18sqCHTD0XwBw==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV9//kfQE5VLxMckDxwqiLux7W/wELqRLQ=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2B1JuAZma
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 20:56:10 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v3 2/3] input: himax_hx83112b: Add hx83102d support
Date: Tue,  1 Dec 2026 20:54:55 +0100
Message-ID: <20261201195456.12571-3-henri@ommer.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201195456.12571-1-henri@ommer.net>
References: <20261201195456.12571-1-henri@ommer.net>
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
Content-Type: text/plain; charset="us-ascii"

The core functionality of the hx83102d is software-compatible with the hx83112b. As with the hx83112b, firmware flashing is unimplemented.

Tested on: Samsung Galaxy A20e (SM-A202F)

Signed-off-by: Henri Ommer <henri@ommer.net>
---
 drivers/input/touchscreen/himax_hx83112b.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/input/touchscreen/himax_hx83112b.c b/drivers/input/touchscreen/himax_hx83112b.c
index d9d57ebf5123..e38e707011b8 100644
--- a/drivers/input/touchscreen/himax_hx83112b.c
+++ b/drivers/input/touchscreen/himax_hx83112b.c
@@ -406,6 +406,12 @@ static const struct himax_chip hx83100a_chip = {
 	.read_events = hx83100a_read_events,
 };
 
+static const struct himax_chip hx83102d_chip = {
+	.id = 0x83102d,
+	.check_id = himax_check_product_id,
+	.read_events = himax_read_events,
+};
+
 static const struct himax_chip hx83112b_chip = {
 	.id = 0x83112b,
 	.check_id = himax_check_product_id,
@@ -414,6 +420,7 @@ static const struct himax_chip hx83112b_chip = {
 
 static const struct i2c_device_id himax_ts_id[] = {
 	{ .name = "hx83100a", .driver_data = (kernel_ulong_t)&hx83100a_chip },
+	{ .name = "hx83102d", .driver_data = (kernel_ulong_t)&hx83102d_chip },
 	{ .name = "hx83112b", .driver_data = (kernel_ulong_t)&hx83112b_chip },
 	{ /* sentinel */ }
 };
@@ -422,6 +429,7 @@ MODULE_DEVICE_TABLE(i2c, himax_ts_id);
 #ifdef CONFIG_OF
 static const struct of_device_id himax_of_match[] = {
 	{ .compatible = "himax,hx83100a", .data = &hx83100a_chip },
+	{ .compatible = "himax,hx83102d", .data = &hx83102d_chip },
 	{ .compatible = "himax,hx83112b", .data = &hx83112b_chip },
 	{ /* sentinel */ }
 };
-- 
Changes in v3: Remove copyright

