Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154973;
	b=C+aB42Dv8zZLoym1cNx2Jpiq8d3CNLusPxDcEOxyjJ0+uE0y8J+k4A9jKsZi2KTzYq4W
	 oYE24C6Cy6a1/ftAOmxQX4Btt6VqJ+49t6qTidY12SgyYvqHYhhXZd4AFOoVOKZuBMoec
	 cC5J5gLQ/iahwAPtU43q+7BbGa+jof2gn4p+uS98pg5qPFhTd3KXagcSFa5wR+eAI5BzE
	 /hg887rfo1WQ8Tyjsna6to6SDfDdaEvuHYq/RC7047lJ3+vdB7UzGVs3+70zZ8zqnqL6g
	 mUcM44Wm6KTOfPYPiV7phHr81zu4aSXcJpU+GsJCUZpl4+5E17CcMobA8wtd3F+BPag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154973;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=ZHHGJg/gdViP0dHgbGzPRPVOrBxNQGuaA6S0/rstJQo=;
	b=OnOYfmNxjFe5DLXyRIet2DiScMRemiTXhDKMhfNA9VwSbXwbU+ZtmuHxK33kvwdKamF+
	 lgJrqkf5X+6/1jDjobHziEpmkAPpmT9KH8mEHnpg8ejBPT7D7wRhfqBQbakhrhH0D/+w0
	 xFNNbec/kh2M+Fj3XDzmtThalQc22vlEOO8PhPbxspZGv0HjRyKGic82Toid3OijfDF4T
	 na0ndEqlPV263Euh4hvON8ax/mNtnBqjWWOG7XDDzH2ba/0iGwcUs5Ncz7upCVwYM7rgo
	 unboutAp68i/YvxQZjTMPcaRxcHLgkvrIQqev0XFFREZSzLTLRF4K52wSvgt/BUQnvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=stgjBd35;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="Zptv/Prh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCC8606A31A;
	Tue,  1 Dec 2026 19:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CCC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=stgjBd35;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Zptv/Prh
ARC-Seal: i=1; a=rsa-sha256; t=1796154969; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ieohv7bVu/zZ4W9pEXs1J1JAhnAllgFzei3FTVvuF945Gf9j1gdP+zq85LJT3xa1p8
    eMFN+CsLPO9uj3vpOObNZc3qs70whJYqkQGxMwgDZJgTHMhS7dmT4lwj9u6VsauaLWJs
    n4g7QaKvCOBE5sIXvjJOX4YyV1W8oJk40cEFz12YEFFR6M2SeKeRZwejuuJBS/cS+hgM
    ZwxeBHBdQdm/hgjuehMdUCono2bbKvdIJI7z0+2/SZE/u+cFQ4PLyIoMy9CPBKYsvfr1
    VPcc9wwH34gs4CMRUEspR7OO+xsYZfL2Z2vh2M1eiIFFVRsi/j21GQu2BGiZzLXdxwlV
    mqtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154969;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=ZHHGJg/gdViP0dHgbGzPRPVOrBxNQGuaA6S0/rstJQo=;
    b=qqpbbcAWSREfzfIxVvJwfYxGeUkqbTvUgXk6Ufuu9jcS+ZPge3V9Yr1jJnZc74ztoq
    JML24gBkNPVEonYl0ui1e2AYY1S1lqRBO8j/qEU2znAZABVMiy7rR0ZHhHvRD1ufxC9n
    mSZqmnkSuE3QZtR4lo6MLTCGEwVXDtqt/RNXlzIuonROUscNwAz0CsfD7mPlsgs2Usdv
    H/PAhaYGoIIJ9Fg7jtfopJ+rSaMhrtbzK4FQI89iWF8Pj0JJAAPxN7rQhJG95QpZsTDf
    a8DlLLahTLQ9fBGDyDL4w+y2pcnSV8IYwpLWbFNJ3JZJxi/eHjUAZTes096wx7bBDm6V
    UpJA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154969;
    s=strato-dkim-0002; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=ZHHGJg/gdViP0dHgbGzPRPVOrBxNQGuaA6S0/rstJQo=;
    b=stgjBd35+tCTDS2tMA6gMKAC6Z44V35TuFBH49D004lcP+q5BRcpsaCVQ6a5qqkRuY
    mD11JoWUjunVuals4KJrF8+7/mgpEp6cTxe3nKJwQgeqX8OfNMEniVqSSUfxR+K+HRhc
    ErO1RyLDr2cou2IinmSuXf/rdtcUP9KOTM9DwecuWhDVIFcsdmbFVIrw9V+nm5spmIUe
    H+1M1lWnRAeMqnCEnCaEqSyt62/qTU8feii4sz5kiMsOWrp8ZRMcdPMTpVb5IakQdWOp
    gbhFToLLo6MgAAqcBfnGF4h60BIK9vopGG5me353wYBAM957L9HeGN3dG8uO08Y4rOmI
    5u0A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796154969;
    s=strato-dkim-0003; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=ZHHGJg/gdViP0dHgbGzPRPVOrBxNQGuaA6S0/rstJQo=;
    b=Zptv/PrhLq7FWswxwGLh4s28TSJL1oFpLxS/A25foz2HwArDG+pSHhQeEKwKE+z20V
    JCdPJcNMUkob1Eka63Dg==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV9//kfQE5VLxMckDxwqiLux7W/wELqRLQ=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2B1Ju9ZmZ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 20:56:09 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v3 1/3] input: himax_hx83112b: Make reset optional
Date: Tue,  1 Dec 2026 20:54:54 +0100
Message-ID: <20261201195456.12571-2-henri@ommer.net>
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

Some versions of Himax touchscreen chips do not have a reset GPIO. In the downstream driver these chips are only reset for firmware flashes.
Since firmware flashes aren't implemented in this driver, resets can be skipped.

Signed-off-by: Henri Ommer <henri@ommer.net>
---
 drivers/input/touchscreen/himax_hx83112b.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/himax_hx83112b.c b/drivers/input/touchscreen/himax_hx83112b.c
index 345ece27fe74..d9d57ebf5123 100644
--- a/drivers/input/touchscreen/himax_hx83112b.c
+++ b/drivers/input/touchscreen/himax_hx83112b.c
@@ -132,6 +132,13 @@ static int himax_bus_read(struct himax_ts_data *ts, u32 address, void *dst,
 
 static void himax_reset(struct himax_ts_data *ts)
 {
+	/* 
+	 * TODO: Replace with software reset when firmware updates are
+	 * 		 implemented.
+	 */
+	if (!ts->gpiod_rst)
+		return;
+
 	gpiod_set_value_cansleep(ts->gpiod_rst, 1);
 
 	/* Delay copied from downstream driver */
@@ -349,7 +356,7 @@ static int himax_probe(struct i2c_client *client)
 		return error;
 	}
 
-	ts->gpiod_rst = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
+	ts->gpiod_rst = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 	error = PTR_ERR_OR_ZERO(ts->gpiod_rst);
 	if (error) {
 		dev_err(dev, "Failed to get reset GPIO: %d\n", error);
-- 
Changes in v3: Shorter comment

