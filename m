Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259943;
	b=K15fYoFrNSCwcDraLT1MOINSte5VtXvlcH0m8uIu0ccY0wt+ZKvb4t/7IM10SGFBzK0S
	 fmcgNWsE9og5y9cE4/ttslZWZVwImpJCywghGLVm8lHYbZQ94bhHS+qe+Dk638LfALTfT
	 7J9urCHSIn9wOho3wmGCXpX75xKSDRlXy2Tk52oy/zt22Pcz3drNTPYavIYCCT+1GoLhY
	 /RU2Uj5MvgGlSE5+EjjpdVXKs/aeM8bCpQWWB7yNdGmi/1Oxtg/MurVoVjQHlSwrOLg/+
	 Qe+E0oNyaEKHpuqfWGho3ms/dzlZiTc38sLIvHdpEXiqND1W+3eB2Px+Wt1B491haTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259943;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=JFOveC5dsaDqPH98tRlJqYys54k533eLrRz6Gnq8gv0=;
	b=EOmNXqXJWTiSnxnmFiFiwwhezTfTHl8c1BUyU886whvvrG1Ml0B7Vw6O5Tu12mS/vrDz
	 NwJN1h8ucxs3b5M/+my36+ED3fBfR36dKNoS3l+IMq2JPTLwNW+LsrJlmh6xeOEQ6Tij0
	 5tEVKcjMgyXbHxqdI0/OYHD0a6/pwzwTWC8w7kkoAEdfgReH1QWfu3Jn3/dVm1/XpSkPV
	 PAf0NXJchRjrz/G+f4anx26sTW+YSEeIQM8YwpFuiinFTnozsmBBQ6OgZ/TFW8iBPE9JW
	 8mBS3Fw9XciRysofhYMjYh2P3sE4tDA8WP7/AnwNjR1KhNSQzfhoXN8BudHyC2eTvIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="LkgL+H/e";
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="/0JgnLqQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A7B606ADA4;
	Mon, 14 Dec 2026 14:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A7B606ADA4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=LkgL+H/e;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=/0JgnLqQ
ARC-Seal: i=1; a=rsa-sha256; t=1797259935; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=dT7bfkmX5MmGyeX2cH4VO6mrIoq5bp/EUP5mGzUjZPbOYFx2W7Yn7Hm28b1m/3Ltrq
    1auVYCQWbPY2lIsNl1IQKLqDIDqCqQKHaT3CcqxcawKaS9DPrxULi/EKJvGWCNAMr7+A
    SalTeiJhibbd2hZL1kWLJDZcQilqeS4J8bpy7yvD7TnSrXFkS/fCEsvadGzceerE75Fr
    ClxTt1zQNGq5P7zCpe1JZxuCCBmipdKpkAwqiS89qV/06Qe4UQHxkCoZxeo3EwhZdun2
    YkrlFHwDemxggnUUodbS4OaK4o64RKKwcqeAEVApYQOoZEcDWn3007RuYuhOIKgpN5aX
    fRSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259935;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=JFOveC5dsaDqPH98tRlJqYys54k533eLrRz6Gnq8gv0=;
    b=PnE1I9pC60fvQG3WuLHiTKkmhskPHxVtZ4wA9FqnLCnK0ywZqIo3O2f4AUKtIlD6Yy
    jTO2HD4xZgttrFrKFQ6AKXyRj5afgItIXtYEvUqGBRzD/8msDwpbYx+Kizzkl1RbDcdG
    +obb6/i6To9evi4ocmjV396ZpRNzx3VNeFcegHlXbosk5UZ52Xzl2DJC1pNXuxdu/dev
    OYPL/J6SZ7EBRP7YD8BY1lB6eJ7hJajF4QLLBlp7hmjKPMquozV5pSHVoXTYfxja2ubm
    R2VpRcC265iDwLKyEquMPyRUCbU0eW7YGKAlf4wuj9CWILZdeuvQGYI+cpcJ0AGgKON0
    dCyA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259935;
    s=strato-dkim-0002; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=JFOveC5dsaDqPH98tRlJqYys54k533eLrRz6Gnq8gv0=;
    b=LkgL+H/eLI6EoxXhQaWgvrfvlc+k8WfPjyL/GL547hE+Ik57T7uERKEna2n7l5iKA7
    AdAQDAzCtF1s2mVTf2ewqqANN+rOpmGmzn5CSy5b+kuhKCEmMl+Nja2/sX3ce2QJmqs7
    o5urSBO2Vn05mBQDyAY+7vT2eUnaqu+5D+Rq0Sl+hjvHb9Rj4vPKJj1D8WVe4oJ8psS2
    Kjo8ZSFfQX4DIWx2ojn0gA8sG3OgjPMRWNv1/MsuGrJk86yBdJB6A+pokZh8A2Qx5ZG2
    WBKw07wqL6Vfsp7qBZuf/Ru9HUZN7OBNKapl/OYdhrqjtDNYrFm74CbwM5zlOrV0/Sm6
    /1Xg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797259935;
    s=strato-dkim-0003; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=JFOveC5dsaDqPH98tRlJqYys54k533eLrRz6Gnq8gv0=;
    b=/0JgnLqQJT9c+I0sbz5Ipet5dndZksCWJhHpum39mbVQmbec4bGE+jH5Z6IeR+/y/5
    c2cDAfAbiUt1R7679XBA==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV91KLjBa47ZlsRjeCgMjo/lM7i3mRhdRA=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2BEEqFPyD
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 14 Dec 2026 15:52:15 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v4 3/3] input: himax_hx83112b: Add hx83102d support
Date: Mon, 14 Dec 2026 15:52:07 +0100
Message-ID: <20261214145207.7626-4-henri@ommer.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145207.7626-1-henri@ommer.net>
References: <20261214145207.7626-1-henri@ommer.net>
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

The hx83102d is software-compatible with the hx83112b but it needs its
own compatible for the model ID check.

Tested on: Samsung Galaxy A20e (SM-A202F)

Signed-off-by: Henri Ommer <henri@ommer.net>
---
 drivers/input/touchscreen/himax_hx83112b.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/input/touchscreen/himax_hx83112b.c b/drivers/input/touchscreen/himax_hx83112b.c
index edf651976f2e..102a15b46805 100644
--- a/drivers/input/touchscreen/himax_hx83112b.c
+++ b/drivers/input/touchscreen/himax_hx83112b.c
@@ -402,6 +402,12 @@ static const struct himax_chip hx83100a_chip = {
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
@@ -410,6 +416,7 @@ static const struct himax_chip hx83112b_chip = {
 
 static const struct i2c_device_id himax_ts_id[] = {
 	{ .name = "hx83100a", .driver_data = (kernel_ulong_t)&hx83100a_chip },
+	{ .name = "hx83102d", .driver_data = (kernel_ulong_t)&hx83102d_chip },
 	{ .name = "hx83112b", .driver_data = (kernel_ulong_t)&hx83112b_chip },
 	{ /* sentinel */ }
 };
@@ -418,6 +425,7 @@ MODULE_DEVICE_TABLE(i2c, himax_ts_id);
 #ifdef CONFIG_OF
 static const struct of_device_id himax_of_match[] = {
 	{ .compatible = "himax,hx83100a", .data = &hx83100a_chip },
+	{ .compatible = "himax,hx83102d", .data = &hx83102d_chip },
 	{ .compatible = "himax,hx83112b", .data = &hx83112b_chip },
 	{ /* sentinel */ }
 };
-- 
2.56.1

