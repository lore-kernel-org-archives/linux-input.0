Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154975;
	b=HbuFmW+XwWs0GxdphAOr956QwVgEIjgh7N96sQjZ/UpuheBGJHX6M0SkNNZvT0Yzk4sz
	 7HpaiNx9mWcUn4BFXUU3/nNUfF+MkuAiZZXd+Zu+/1HqP9d7ApbR/KQ88OqbIANgqM2O/
	 W+CDF4vy+o965v1al6g73Q+u9+VuB6f/+e/Pf4ykrc9AYRfpysfsiili54DWbj8guybKE
	 pFFYwYN5p/l7cCDRFeOk2lD26sgyJ3H2dROfU3Kdxh9bQ7BzP5MezVWZAqGetl/fehpqw
	 20FgvBTIng01fhYPP5xy9dHYs8uUO2IYrAqlBFCzSVgqPcSPk3rGX/x/sHPOAfgf5ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154975;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=06aU013Lr2bq+tTk7qBQdg7tM/w2oRx+gmo1dupfU1U=;
	b=E6uBgSOX58DK6v7sBY7lfJRaNUV7tc2BoJPc+T9F+tKPprInvyjDLjnYnTU0yiwt8AG1
	 jVFYrrQI4siGn8XHDyGtDS2rBAra3tv9xgapJV3o0upQlP4g4jIrjv57NtiQiaokAvKE2
	 +NyApym1R5MGCq6AOkoD0kA0YXPxUGOfnzjazb5tSIAJA/iLwRteEFTZY70necCdZXhCd
	 RKzJE6Et3X+NQ/QJmv7mZn83ORc5Q+hmpq32Gmn2BLCoRv+GwWQvXITmpBI9kG4GGDJeF
	 69IHXvC4qO7x0xkbGGibVwOHvFjv2+o1i2rD0Y2TQJV/xaOMlBS4av3RYyk4Z06JOyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Cy2wcsiX;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iHWIozNM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45199606A33A;
	Tue,  1 Dec 2026 19:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45199606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Cy2wcsiX;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iHWIozNM
ARC-Seal: i=1; a=rsa-sha256; t=1796154972; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qSaPayVFzCVYYkE3Kon45tEPzrdwgKriRhAIAJSCL+NK1PMf1NK9TCclEHav//mJpo
    WvTHsrWrbrlaOK5oO35WycJPbD3BFvTko5LTAO9SN3AvFSHWn4nWwuqmE52EbqtQButV
    daF2Yxp3NoiiqSgT3HPkib5+LhhHMxVOQPGfMh549fuCo1L/6P66kqZtJIuWA3rV8NrS
    8PQ9Zy7Ck10UDAaBhB+8NbzW2z1CgSP/dr8ZaGi4dH32e15ZBmBV/U/iJulBEfmymOLN
    SsmchKabKPMdUGaouUga3lFMQDfU62PtaI1ZRG4RPLhixpPC4r3BUiGwWXXFUnUO4qoU
    zYEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154972;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=06aU013Lr2bq+tTk7qBQdg7tM/w2oRx+gmo1dupfU1U=;
    b=HdA3OSGZZLzRNQii2M9Tnzq8t8IXG7YzOSIV9oX4a1AbCJ9Gbp06cZFQpXZSp1Qa2I
    hWKyqLyGb6nN6+ErnAju5vGaBT4XpX0IsZ1bKoBOImoRKjA9jTaOIGQ1p039oc9IBn+u
    733ToTJfh7WghW5HADxiU/haE+girCxWJFC1ET9HVtdHOPRwYD6XVp3ak2kLE+zZYUSY
    u2WBvoYj2NIZYei/LPITbkCqw0amtfUrffuO1tpuiiddoay+wJ4gU2fk2Jepvy79Ovjw
    FdgpD3BxC8PNZzxkrjqA+wk3mi3yENpbY+amHERoLqMt/lTbIeggv6arj4Cb/pDvKPog
    /VaQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154972;
    s=strato-dkim-0002; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=06aU013Lr2bq+tTk7qBQdg7tM/w2oRx+gmo1dupfU1U=;
    b=Cy2wcsiXmLmKk9iVMgDF+KIj6nWs0cChrezoNrt7ol60w1SgYsoC7YIMuIorRCAlSf
    +ImRnugiWC2ARgAX8pUzTI4xB528TSspK8wpj702QBja+Ow5Kv4AC2b1Wgsv4Ulbv9FW
    x6t60eRp3gFjh9/Wu/Bs55XviuhBl21Iozyssr8e1plhG9Nd872NjcxnjiArQh96w+3C
    w3r87zvKYlantqbpCCupFQqndF602U6Q8nmFwNNidWkWP6hD/sKaHLnGY0IfgpRlQApo
    TVuPQCJBg7x4hd4P3t2fWibbXWjCOaoyVVMHatdCUa7ADfHZ11CAA4wtVd/0+kxd2S09
    YGGg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796154972;
    s=strato-dkim-0003; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=06aU013Lr2bq+tTk7qBQdg7tM/w2oRx+gmo1dupfU1U=;
    b=iHWIozNMZL9pgyu/1ccjfOuzGwqjmoS50vaCXrhw+cHRqFS5nDTLibGPpBoke56v5t
    1MTz7AUZyQPbg2YX73CA==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV9//kfQE5VLxMckDxwqiLux7W/wELqRLQ=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2B1JuBZmb
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 20:56:11 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v3 3/3] dt-bindings: touchscreen: trivial-touch: Add hx83102d
Date: Tue,  1 Dec 2026 20:54:56 +0100
Message-ID: <20261201195456.12571-4-henri@ommer.net>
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

Adds the Himax hx83102d touchscreen chip compatible string.
The hx83102d is mostly software-compatible with the hx83112b.

Signed-off-by: Henri Ommer <henri@ommer.net>
---
 .../devicetree/bindings/input/touchscreen/trivial-touch.yaml  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
index 6316a8d32f39..d0ee79ba096d 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
@@ -16,9 +16,9 @@ properties:
       - azoteq,iqs550
       - azoteq,iqs572
       - azoteq,iqs525
-      # Himax hx83100a touchscreen controller
+      # The Himax hx83100a, hx83102d and hx83112b touchscreen controllers
       - himax,hx83100a
-      # Himax hx83112b touchscreen controller
+      - himax,hx83102d
       - himax,hx83112b
       # Hynitron cstxxx series touchscreen controller
       - hynitron,cst340
-- 
Changes in v3: Commit wording

