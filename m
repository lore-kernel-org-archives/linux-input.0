Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776843;
	b=UlscTLYoSnzCgB2tkzIawDEqgiJ1NOfL1QqaVPSj6r3wHJG6LDAqDuwGcwmpmTQW5KBi
	 au5T4haheaAj5kCSB9Olo78oaj6q7gM/X5R4qdX+ky4YwaFIzujN1dXDfy5rdCw9SbO4J
	 M5db9NWSBFYaacJ1HBCs3npqqngmrgcYvOJnze/Vq+2yCQensEN+WBYd1Yo1eEr6gI2y2
	 5jY7jfwk5JwC3925DMlJvM1PR/7IF3EzaHkkI3f+J3kh5OQoGuGsoh+hJ5WmFM0/RwPkg
	 BCr66YxXhPyAA60bKAMqV4kHmolycSnlpkQxyGGjY7jP452B+8RLKkTfBw43VeROZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T92e43JYLv3zEXv/6ULOuNJSPYOcCIz/Da51CIWPKjI=;
	b=nVPomibt5xQXngKQ0m/z5w/uWZ6vzF+U3CBYiPUAZZzZUwr0UV7M989LhLfti0lylQfO
	 1jugjP4i9R8Ks18Y+eNvXsJXuhzvEhdfu26r+xrG1yaDLSZPiLlEtPF8Qvr9j9naCbPjX
	 fwr9gAbvypIuENa27RDtkJmr/xyzijVBeGu1GFH61Hl9nX2oXJ8Jpw2RhfZgoGpb6U94G
	 ySgrtQL/DCu9oh+ZQB2Ov4NDiCgVu4Kx1HJyrZSXmpQJ0Bjn4JCsybNWBVInC+WmWRsRM
	 3384otd9l9SQpxYV233jLwoOXha9M4GLh6Di0GpLLpp7ZktFG9CAwZ/JNiV/oF1wOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNi4e3ba;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E16606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 00:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNi4e3ba
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so2201655e9.2
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 16:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796776842; x=1797381642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T92e43JYLv3zEXv/6ULOuNJSPYOcCIz/Da51CIWPKjI=;
        b=tNi4e3ba8uRv8vt0HaM6Y3z8E+oLBRp5jVkcrBXdHETYutOQRdhs+9RDLJIW/QrCdA
         fD74t7is68qzfvWYjzz2Jgwt6r9oilx+VuCmFuMVNZ4BKHptfU/rMwzJmwzSx+pk932H
         PrqcXHUTHwQzvuCg1KKPSSCfxFKx0DkFR+yaaf9Cn2SInHNm0hmWEdyCiQIrWgo+yDK4
         g1Fik03QcVplWmMHqybl12lt7Gj/3910eJpycg7u+6rksXMZ6UvzCzmoqBUQVL2FTlQl
         axxZgIPkqbLH8GwqZCbSF4KroRn97qCKXt5LLxfUgPtUtm7IvCulwID/2Ow0uTk7Ih0a
         4hjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776842; x=1797381642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T92e43JYLv3zEXv/6ULOuNJSPYOcCIz/Da51CIWPKjI=;
        b=0UEwmw7YA25B2DcOoEt4Qm0wI6higyo+qyC/M1WFuxyoT2i9sNV87WhXZIt3J+CB/a
         +B4Av334q7dcVGv5J0ytMtQpPE4fYJ+Emf2FiqASuALySMzUM5DIJvkBZyN7ssAaRNkj
         1LEJM9iFeRR2it1vwzzIxcbx+ETvBIjuBPrl27VCa4Wx+tJ0bbQ4NfMRP9veXKjcy2Cw
         PoK5+spyxJzy3TFkn7zraG64kT1Y2SdXCddbAvirgZsmWXvS8coBE3c11hcmx7SmlCfm
         SADwYAvBI7UEC5MuMTsSPOPxxMM1DTd4NuUNTKk2yFW90HwtihSHTPOhC4zPb2c+to01
         Krpw==
X-Gm-Message-State: APuU4Z/m/aLkoijVe8M2xux68rvkokqKIVMPyd4kDDzOt3Emz9BJ52Jx
	9K3R8P26ffmpTj4Y6TIo8Iuvvje9zzd1BEYvW68OGrccSHMj3Hj7ZLR2
X-Gm-Gg: AZFdTZdpgw+m7/1dGCcVWKxIva/Rz4Sr9kSZK5PWpvsOCCe1zrN9CpBtJ7c3kIvvTi/
	LIUKLZaa6e8pxnYw0NV7EptVNxnnnnaRi8EOiJTQRqHdipWLBq4SVKjuh4eaZbbvDcaJkqPIV/a
	b9jaG56gVINy5YpLsf7Utolerr5sR3Mh5o1BIQAeLaeF6v9YQ30z6X2qiNRsT29fjVxs65ir/FL
	cF3qncjdqJRynhc2Ktiu/iBZjRmrs/QOHwFhMJMssxZGmShu+sNf5yjPDRA817aJRfK1uJLXFiJ
	n4jXQSv6Y5RITEOiDiRqMHDTrS6ObsPPhXdZgM1UGyjMuoXw/l34fnxwqgscfrqYYi3G52tciii
	17w7OMzCpHPu6wthVDY6T+zcXEDoNiPGe5JBpP6jDGxhn0Qyu2U6OVAu9UV9Oll0wTSngRnVU6Z
	ONFswKW5666slvPVJNaJcSScAoeLE+3PfRyH715+pYjKVQ1c17rmYBhQHhpPLXMzO+1arjgtpSj
	apVos9QXBudlDEn1RdjWuFPW+R6GJajJyJDSblS0p7GHWDEJHxwONqzMakwaF95HsekEm60MvaI
	Pfq286/hZ5Ic0e1xnW7AZyT0lYKWdcyB8RyUoz9toor4DAf/vx1SHVJrc9Yq
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr20881295e9.29.1796776841656;
        Tue, 08 Dec 2026 16:40:41 -0800 (PST)
Received: from fedora (xcpe-84-227-42-200.dyn.res.sunrise.net. [84.227.42.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1cca7esm11426615e9.2.2026.12.08.16.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:40:41 -0800 (PST)
From: Christos Komis <ckkomis@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	doublej472@gmail.com,
	Christos Komis <ckkomis@gmail.com>
Subject: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
Date: Wed,  9 Dec 2026 01:39:50 +0100
Message-ID: <20261209003950.23093-1-ckkomis@gmail.com>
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

The GameSir T4 Kaleid and the 2.4 GHz receiver of the GameSir G7 Pro
(White Trimode edition) share the USB ID 3537:1004. The G7 Pro receiver
exposes GIP interfaces (class 0xff, subclass 0x47, protocol 0xd0), but
the table entry hard-codes XTYPE_XBOX360, so rumble does not work. The
same controller works when connected by cable (3537:1003), which is not
in the table and is detected as XTYPE_XBOXONE.

Set the entry's type to XTYPE_UNKNOWN so that xpad_probe() picks the
type from the interface descriptor.

Tested on a G7 Pro White Trimode through its receiver (bcdDevice 1.47):
rumble works with fftest and Steam. Not tested on a T4 Kaleid.

Signed-off-by: Christos Komis <ckkomis@gmail.com>
---
 drivers/input/joystick/xpad.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 86f4e756a7fc..2afa7001f891 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -409,7 +409,7 @@ static const struct xpad_device {
 	{ 0x3285, 0x0662, "Nacon Revolution5 Pro", 0, XTYPE_XBOX360 },
 	{ 0x3285, 0x0663, "Nacon Evol-X", 0, XTYPE_XBOXONE },
 	{ 0x3507, 0x000b, "ZENAIM LEVERLESS", 0, XTYPE_XBOX360 },
-	{ 0x3537, 0x1004, "GameSir T4 Kaleid", 0, XTYPE_XBOX360 },
+	{ 0x3537, 0x1004, "GameSir T4 Kaleid / G7 Pro", 0, XTYPE_UNKNOWN },
 	{ 0x3537, 0x100f, "GameSir Nova 2 Lite", 0, XTYPE_XBOX360 },
 	{ 0x3537, 0x1010, "GameSir G7 SE", 0, XTYPE_XBOXONE },
 	{ 0x3537, 0x1040, "GameSir Nova Lite", 0, XTYPE_XBOX360 },
-- 
2.56.1

